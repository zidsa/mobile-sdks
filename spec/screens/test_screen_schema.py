import copy
import json
import unittest
from pathlib import Path

from jsonschema import Draft202012Validator, FormatChecker

HERE = Path(__file__).parent
SCHEMA = json.loads((HERE / "screen.v1.schema.json").read_text())
VALIDATOR = Draft202012Validator(SCHEMA, format_checker=FormatChecker())
EXAMPLES = sorted((HERE / "examples").glob("*.json"))
PAGES = sorted((HERE.parent / "kit" / "pages").glob("*.json"))


def screen(*blocks):
    return {"version": 1, "blocks": list(blocks)}


class ScreenSchemaTest(unittest.TestCase):
    def test_schema_is_valid_draft_2020_12(self):
        Draft202012Validator.check_schema(SCHEMA)

    def test_examples_validate_and_link_to_each_other(self):
        self.assertTrue(EXAMPLES)
        types = set()
        for path in EXAMPLES:
            doc = json.loads(path.read_text())
            errors = [e.message for e in VALIDATOR.iter_errors(doc)]
            self.assertEqual(errors, [], path.name)
            types |= {b["type"] for b in doc["blocks"]}
            for url in _screen_links(doc):
                self.assertTrue((path.parent / url).is_file(), f"{path.name} -> {url}")
        self.assertEqual(types, {
            "banner", "brand_list", "cart_button", "category_list", "image",
            "links", "product_detail", "product_grid", "text",
        })

    def test_kit_pages_validate(self):
        self.assertEqual([p.stem for p in PAGES], sorted(json.loads((HERE.parent / "kit" / "fixtures.json").read_text())["pages"]))
        for path in PAGES:
            doc = json.loads(path.read_text())
            self.assertEqual([e.message for e in VALIDATOR.iter_errors(doc)], [], path.name)

    def test_kit_home_fixtures_validate(self):
        kit = json.loads((HERE.parent / "kit" / "fixtures.json").read_text())
        for case in kit["home"]:
            doc = {"version": 1, "blocks": case["blocks"]}
            self.assertEqual([e.message for e in VALIDATOR.iter_errors(doc)], [], case["name"])
        for case in kit["url_action"]:
            if case["action"]:
                doc = {"version": 1, "blocks": [{"type": "links", "items": [{"label": "x", "action": case["action"]}]}]}
                self.assertEqual([e.message for e in VALIDATOR.iter_errors(doc)], [], case["url"])

    def test_every_action_type_is_valid_in_a_links_block(self):
        actions = [
            {"type": "open_product", "product": "shirt"},
            {"type": "open_category", "category": "winter"},
            {"type": "open_brand", "brand": "addidas"},
            {"type": "open_screen", "url": "sale.json"},
            {"type": "open_screen", "url": "https://example.com/screens/sale.json"},
            {"type": "open_url", "url": "https://example.com", "external": True},
            {"type": "open_cart"},
            {"type": "open_checkout"},
            {"type": "open_blog", "post": "hello-world"},
            {"type": "open_page", "page": "about-us"},
            {"type": "add_to_cart", "product": "shirt", "quantity": 2},
            {"type": "search", "query": "abaya"},
        ]
        doc = screen({"type": "links", "items": [{"label": "x", "action": a} for a in actions]})
        self.assertEqual([e.message for e in VALIDATOR.iter_errors(doc)], [])

    def test_rejects_invalid_screens(self):
        grid = {"type": "product_grid"}
        cases = {
            "missing version": {"blocks": []},
            "unknown version": {"version": 2, "blocks": []},
            "unknown top-level field": {**screen(), "store_id": 1},
            "unknown block type": screen({"type": "video", "src": "https://x.y/v.mp4"}),
            "unknown block field": screen({**grid, "color": "red"}),
            "text without text": screen({"type": "text"}),
            "empty text": screen({"type": "text", "text": ""}),
            "bad language code": screen({"type": "text", "text": {"english": "Hi"}}),
            "http image": screen({"type": "image", "src": "http://x.y/a.png"}),
            "banner without slides": screen({"type": "banner", "slides": []}),
            "grid limit above 48": screen({**grid, "limit": 49}),
            "grid columns above 4": screen({**grid, "columns": 5}),
            "grid sort not in the API": screen({**grid, "source": {"sort_by": "name"}}),
            "grid filter not in the API": screen({**grid, "source": {"color": "red"}}),
            "grid brand not a uuid": screen({**grid, "source": {"brand": "nike"}}),
            "grid singular category key": screen({**grid, "source": {"category": "30807"}}),
            "grid categories double comma": screen({**grid, "source": {"categories": "30807,,30809"}}),
            "grid categories by slug": screen({**grid, "source": {"categories": "winter"}}),
            "grid layout not listed": screen({**grid, "layout": "list"}),
            "text style not listed": screen({"type": "text", "text": "x", "style": "huge"}),
            "text with no language": screen({"type": "text", "text": {}}),
            "empty product ref": screen({"type": "text", "text": "x", "action": {"type": "open_product", "product": ""}}),
            "zero aspect ratio": screen({"type": "image", "src": "https://x.y/a.png", "aspect_ratio": 0}),
            "zero autoplay": screen({"type": "banner", "autoplay_seconds": 0, "slides": [{"image": "https://x.y/a.png"}]}),
            "category columns above 4": screen({"type": "category_list", "columns": 5}),
            "brand columns above 4": screen({"type": "brand_list", "columns": 5}),
            "unknown brand_list field": screen({"type": "brand_list", "parent": "x"}),
            "open_brand without brand": screen({"type": "text", "text": "x", "action": {"type": "open_brand"}}),
            "cart placement not listed": screen({"type": "cart_button", "placement": "top"}),
            "unknown text field": screen({"type": "text", "text": "x", "color": "red"}),
            "unknown image field": screen({"type": "image", "src": "https://x.y/a.png", "color": "red"}),
            "unknown banner field": screen({"type": "banner", "slides": [{"image": "https://x.y/a.png"}], "color": "red"}),
            "unknown slide field": screen({"type": "banner", "slides": [{"image": "https://x.y/a.png", "color": "red"}]}),
            "unknown category_list field": screen({"type": "category_list", "color": "red"}),
            "unknown product_detail field": screen({"type": "product_detail", "color": "red"}),
            "unknown cart_button field": screen({"type": "cart_button", "color": "red"}),
            "unknown cart field": screen({"type": "cart", "limit": 3}),
            "reviews limit above 48": screen({"type": "reviews", "limit": 49}),
            "questions limit zero": screen({"type": "questions", "limit": 0}),
            "open_checkout with a field": screen({"type": "text", "text": "x", "action": {"type": "open_checkout", "url": "https://x.y"}}),
            "blog_list limit above 48": screen({"type": "blog_list", "limit": 49}),
            "unknown blog_post field": screen({"type": "blog_post", "color": "red"}),
            "page with an empty slug": screen({"type": "page", "page": ""}),
            "unknown faqs field": screen({"type": "faqs", "limit": 3}),
            "unknown shipping_payment field": screen({"type": "shipping_payment", "color": "red"}),
            "open_blog without post": screen({"type": "text", "text": "x", "action": {"type": "open_blog"}}),
            "open_page with a url": screen({"type": "text", "text": "x", "action": {"type": "open_page", "page": "a", "url": "https://x.y"}}),
            "unknown links field": screen({"type": "links", "items": [{"label": "x", "action": {"type": "open_cart"}}], "color": "red"}),
            "unknown links item field": screen({"type": "links", "items": [{"label": "x", "action": {"type": "open_cart"}, "color": "red"}]}),
            "links without items": screen({"type": "links", "items": []}),
            "unknown action": screen({"type": "text", "text": "x", "action": {"type": "share"}}),
            "open_product without product": screen({"type": "text", "text": "x", "action": {"type": "open_product"}}),
            "action field from another type": screen({"type": "text", "text": "x", "action": {"type": "open_cart", "product": "a"}}),
            "open_url over http": screen({"type": "text", "text": "x", "action": {"type": "open_url", "url": "http://x.y"}}),
            "open_url to another scheme": screen({"type": "text", "text": "x", "action": {"type": "open_url", "url": "javascript:alert(1)"}}),
            "open_screen to another scheme": screen({"type": "text", "text": "x", "action": {"type": "open_screen", "url": "file:///etc/passwd"}}),
            "zero quantity": screen({"type": "text", "text": "x", "action": {"type": "add_to_cart", "product": "a", "quantity": 0}}),
        }
        for name, doc in cases.items():
            with self.subTest(name):
                self.assertFalse(VALIDATOR.is_valid(copy.deepcopy(doc)))


def _screen_links(node):
    if isinstance(node, dict):
        if node.get("type") == "open_screen" and not node["url"].startswith("https://"):
            yield node["url"]
        for value in node.values():
            yield from _screen_links(value)
    elif isinstance(node, list):
        for value in node:
            yield from _screen_links(value)


if __name__ == "__main__":
    unittest.main()
