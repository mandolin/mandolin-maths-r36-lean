import json, pathlib, re

items = json.loads(pathlib.Path("prove2me-draft-items.json").read_text())
source = pathlib.Path("Challenge.lean").read_text()
assert len(items) == 14 and sum(i["kind"] == "theorem" for i in items) == 10
assert len(set(i["lean_name"] for i in items)) == 14
for item in items:
    assert pathlib.Path(item["path"]).read_text() == item["code"], item["lean_name"]
    assert not re.search(r"^import Mathlib\s*$", item["preamble"], re.M), item["lean_name"]
    n = item["lean_name"].split(".")[-1]
    m = re.search(r"^(?:structure|def|theorem) " + re.escape(n) + r"\b", source, re.M)
    assert m, n
    end = source.find("\n\n", m.start())
    decl = source[m.start():end]
    assert decl in item["statement"], n
    if item["kind"] == "definition":
        assert "sorry" not in decl
    else:
        assert decl.rstrip().endswith("sorry")
print("All 14 item declarations match the successfully checked monolithic statement source.")
