import unittest

from normalize_spec import normalize


def op(op_id, tag):
    return {"operationId": op_id, "tags": [tag]}


class NormalizeTest(unittest.TestCase):
    def test_shortens_ids_prefixes_collisions_and_drops_internal(self):
        spec = {
            "paths": {
                "/api/categories": {"get": op("list_categories_api_categories_get", "Categories")},
                "/ucp/categories": {"get": op("list_categories_ucp_categories_get", "UCP")},
                "/products/{product_id}": {"get": op("get_product_products__product_id__get", "Products")},
                "/debug": {"post": op("debug_debug_post", "internal")},
            },
            "components": {"schemas": {}},
        }
        out = normalize(spec)
        ids = sorted(o["operationId"] for p in out["paths"].values() for o in p.values())
        self.assertEqual(ids, ["get_product", "list_categories", "ucp_list_categories"])
        self.assertNotIn("/debug", out["paths"])

    def test_storefront_ids_do_not_change_when_a_ucp_route_goes(self):
        def ids(with_ucp):
            paths = {"/api/categories": {"get": op("list_categories_api_categories_get", "Categories")}}
            if with_ucp:
                paths["/ucp/categories"] = {"get": op("list_categories_ucp_categories_get", "UCP")}
            out = normalize({"paths": paths, "components": {"schemas": {}}})
            return sorted(o["operationId"] for p in out["paths"].values() for o in p.values())
        self.assertEqual(ids(True), ["list_categories", "ucp_list_categories"])
        self.assertEqual(ids(False), ["list_categories"])

    def test_untagged_operation_keeps_its_short_id(self):
        spec = {"paths": {"/health": {"get": {"operationId": "health_health_get"}}}, "components": {"schemas": {}}}
        self.assertEqual(normalize(spec)["paths"]["/health"]["get"]["operationId"], "health")

    def test_untagged_operation_colliding_with_a_tagged_one_gets_unique_ids(self):
        spec = {
            "paths": {
                "/api/categories": {"get": op("list_categories_api_categories_get", "Categories")},
                "/categories": {"get": {"operationId": "list_categories_categories_get"}},
            },
            "components": {"schemas": {}},
        }
        out = normalize(spec)
        ids = sorted(o["operationId"] for p in out["paths"].values() for o in p.values())
        self.assertEqual(ids, ["_list_categories", "categories_list_categories"])

    def test_any_or_null_becomes_free_form(self):
        spec = {
            "paths": {},
            "components": {"schemas": {"Cart": {"properties": {"customer": {
                "anyOf": [{}, {"type": "null"}], "title": "Customer"}}}}},
        }
        out = normalize(spec)
        self.assertEqual(out["components"]["schemas"]["Cart"]["properties"]["customer"], {"title": "Customer"})

    def test_unions_become_free_form_and_ref_or_null_becomes_optional_ref(self):
        spec = {
            "paths": {},
            "components": {"schemas": {"Cart": {"required": ["brand"], "properties": {
                "id": {"anyOf": [{"type": "integer"}, {"type": "string"}, {"type": "null"}], "title": "Id"},
                "brand": {"anyOf": [{"$ref": "#/components/schemas/Brand"}, {"type": "null"}]},
            }}}},
        }
        cart = normalize(spec)["components"]["schemas"]["Cart"]
        self.assertEqual(cart["properties"]["id"], {"title": "Id"})
        self.assertEqual(cart["properties"]["brand"], {"$ref": "#/components/schemas/Brand"})
        self.assertEqual(cart["required"], [])

    def test_untyped_params_become_strings_and_extra_allow_is_dropped(self):
        spec = {
            "paths": {"/products": {"get": {"operationId": "list_products_products_get", "tags": ["Products"],
                                            "parameters": [{"name": "page", "in": "query", "schema": {"title": "Page"}}]}}},
            "components": {"schemas": {"Seo": {"additionalProperties": True, "properties": {"title": {"type": "string"}}}}},
        }
        out = normalize(spec)
        self.assertEqual(out["paths"]["/products"]["get"]["parameters"][0]["schema"], {"title": "Page", "type": "string"})
        self.assertNotIn("additionalProperties", out["components"]["schemas"]["Seo"])

    def test_optional_param_or_null_becomes_plain_optional(self):
        brand = {"name": "brand", "in": "query", "required": False, "schema": {
            "anyOf": [{"format": "uuid", "type": "string"}, {"type": "null"}], "title": "Brand"}}
        token = {"name": "X-Token", "in": "header", "required": True, "schema": {
            "anyOf": [{"type": "string"}, {"type": "null"}]}}
        spec = {
            "paths": {"/products": {"get": {"operationId": "list_products_products_get", "tags": ["Products"],
                                            "parameters": [brand, token]}}},
            "components": {"schemas": {}},
        }
        brand_out, token_out = normalize(spec)["paths"]["/products"]["get"]["parameters"]
        self.assertEqual(brand_out["schema"], {"format": "uuid", "type": "string", "title": "Brand"})
        self.assertIn("anyOf", token_out["schema"])


if __name__ == "__main__":
    unittest.main()
