import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def pages():
    out = {}
    for path in sorted((ROOT / "spec/kit/pages").glob("*.json")):
        doc = json.loads(path.read_text())
        doc.pop("$schema", None)
        text = json.dumps(doc, ensure_ascii=False, separators=(",", ":"))
        # Kotlin raw strings template `$`, Swift raw strings end at `"#`, Dart raw strings at `'''`.
        assert "$" not in text and '"#' not in text and "'''" not in text, path.name
        out[path.stem] = text
    return out


def main():
    p = pages()
    targets = {
        "js/src/pages.ts": f"export const KIT_PAGES = {{\n"
        + "".join(f"  {k}: {v},\n" for k, v in p.items())
        + "} as const;\n\nexport type KitPageName = keyof typeof KIT_PAGES;\n",
        "flutter/lib/src/kit_pages.dart": f"const kitPagesJson = <String, String>{{\n"
        + "".join(f"  '{k}': r'''{v}''',\n" for k, v in p.items())
        + "};\n",
        "android/src/main/kotlin/sa/zid/storefront/KitPages.kt": f"package sa.zid.storefront\n\ninternal val KIT_PAGES: Map<String, String> = mapOf(\n"
        + "".join(f'    "{k}" to """{v}""",\n' for k, v in p.items())
        + ")\n",
        "ios/Sources/ZidMobileSDKs/KitPages.swift": f"let kitPagesJSON: [String: String] = [\n"
        + "".join(f'    "{k}": #"{v}"#,\n' for k, v in p.items())
        + "]\n",
    }
    for rel, text in targets.items():
        (ROOT / rel).write_text(text)


if __name__ == "__main__":
    main()
