#!/usr/bin/env python3
"""Emits one maximal JSON fixture per generated resource from Stripe's OpenAPI spec.

    Scripts/spec-fixture.py spec3.sdk.json

Every property is populated with a deterministic sample, so a type that drops a field on decode
shows up as a difference in the parity test rather than as a nil nobody noticed. Written to
Tests/StripeTests/Fixtures/<schema>.json and committed.
"""
import importlib.util
import json
import pathlib
import re
import sys

SPEC = json.load(open(sys.argv[1]))
S = SPEC["components"]["schemas"]
_spec = importlib.util.spec_from_file_location("gen", pathlib.Path(__file__).with_name("generate-models.py"))
_gen = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(_gen)
RESOURCES = dict(_gen.RESOURCES)          # schema -> Swift path, the generator's own list
DEPTH = 4


def ref(node):
    if "$ref" in node:
        return node["$ref"].split("/")[-1]
    for m in node.get("anyOf", []):
        if "$ref" in m:
            return m["$ref"].split("/")[-1]
    return None


def offers_id(node):
    """`anyOf: [string, $ref]` — an id that may be expanded. Only then is a string valid."""
    if node.get("type") == "array":
        node = node.get("items", {})
    return any(m.get("type") == "string" for m in node.get("anyOf", []))


def documented_value(node, exclude):
    """The first back-ticked token in a description: many free strings document their values
    ("one of `open`, `paid`, or `canceled`") without declaring an enum. Tokens that are field
    names in scope are skipped — a description of `type` that mentions `next_action` is not
    offering `next_action` as a value."""
    for m in re.finditer(r"`([a-z][a-z0-9_]*)`", node.get("description", "")):
        if m.group(1) not in exclude:
            return m.group(1)
    return None


def is_resource_union(node):
    refs = [m["$ref"].split("/")[-1] for m in node.get("anyOf", []) if "$ref" in m]
    if len(refs) > 1 and not offers_id(node):
        return True
    r = ref(node)          # a bare $ref to a schema that is itself a union (`payment_source`)
    return bool(r) and len(refs) <= 1 and "anyOf" in S.get(r, {}) and "properties" not in S.get(r, {})


def sample(node, prop, expandable, depth, stack, parent=None, siblings=()):
    """A sample value for one property schema."""
    r = ref(node)
    if r and offers_id(node):
        return [f"{r}_1"] if node.get("type") == "array" else f"{r}_1"
    if is_resource_union(node):
        return None          # a fixture cannot pick a member
    t = node.get("type")
    if t == "array":
        item = node.get("items", {})
        v = sample(item, prop, set(), depth, stack)
        return [] if v is None else [v]
    if r:
        return build(r, depth - 1, stack, parent=prop)      # always the object, resource or not
    if t == "string":
        if "enum" in node and node["enum"]:
            return node["enum"][0]
        if node.get("format") == "currency" or "currenc" in prop:
            return "usd"
        if "statement_descriptor" in prop:
            return "EMBERFILM"        # Stripe allows 22 characters
        # a description often names sibling fields ("if `address_zip` was provided…"); those
        # are not values either
        return documented_value(node, {prop, parent, *siblings}) or f"{prop}_1"
    if t == "integer":
        return 1700000000 if node.get("format") == "unix-time" else 1
    if t == "number":
        return 1.5
    if t == "boolean":
        return True
    if t == "object":
        if "properties" in node:
            return build_inline(node, depth - 1, stack, parent=prop)
        extra = node.get("additionalProperties")
        if isinstance(extra, dict) and extra:
            v = sample(extra, prop, set(), depth, stack)
            key = "usd" if "currency" in prop else "key"
            return {} if v is None else {key: v}
        return {"key": "value"}
    return None


def build_inline(schema, depth, stack, parent=None):
    if depth < 0:
        return None
    out = {}
    expandable = set(schema.get("x-expandableFields", []))
    names = tuple(schema.get("properties", {}).keys())
    for prop, node in schema.get("properties", {}).items():
        v = sample(node, prop, expandable, depth, stack, parent=parent, siblings=names)
        if v is not None:
            out[prop] = v
    return out


def build(name, depth, stack, parent=None):
    if depth < 0 or name in stack:
        return None
    return build_inline(S[name], depth, stack | {name}, parent=parent)


out_dir = pathlib.Path("Tests/StripeTests/Fixtures")
out_dir.mkdir(parents=True, exist_ok=True)
for name in RESOURCES:
    obj = build(name, DEPTH, frozenset())
    obj["id"] = f"{name}_1"
    (out_dir / f"{name}.json").write_text(json.dumps(obj, indent=1, sort_keys=True) + "\n")
print(f"{len(RESOURCES)} fixtures written")

# The decode gate, one case per generated resource, kept in step with the generator's list.


def test_name(resource: str) -> str:
    words = "".join(w.title() for w in re.split(r"[._]", resource))
    return words[0].lower() + words[1:]


cases = "".join(
    f'    @Test("{name}") func {test_name(name)}() throws {{ try Self.decodes("{name}", as: {path}.self) }}\n'
    for name, path in ((n, p.lstrip("/") if p.startswith("/") else f"Stripe.{p}") for n, p in RESOURCES.items()))
TEST_FILE = pathlib.Path("Tests/StripeTests/FixtureDecodingTests.swift")
TEST_FILE.write_text(f'''{_gen.LICENSE_HEADER}
import Foundation
import Testing

@testable import Stripe

/// Every generated resource decodes a fixture in which every spec field is populated.
///
/// Written by Scripts/spec-fixture.py. A resource must accept every value the spec allows; a
/// rejection here is a model that will throw on a real object one day.
@Suite("Spec fixture decoding")
struct FixtureDecodingTests {{

    private static func fixture(_ name: String) throws -> Data {{
        let url = try #require(Bundle.module.url(forResource: name, withExtension: "json", subdirectory: "Fixtures"))
        return try Data(contentsOf: url)
    }}

    /// The type a placeholder in `Stripe.Ref` stands for.
    private static func model<R: Stripe.ResourceReference>(of _: R.Type) -> Any.Type {{ R.Model.self }}

    private static func decodes<T: Decodable>(_ schema: String, as type: T.Type) throws {{
        let data = try fixture(schema)
        do {{
            _ = try StripeAPI.decoder.decode(type, from: data)
        }} catch let error as DecodingError {{
            Issue.record("\\(schema): \\(error)")
        }}

        // An event finds the model by this name. `import Stripe` links every module, so a placeholder
        // with no model here means a module forgot its conformance.
        guard let name = try StripeAPI.decoder.decode([String: Stripe.JSONValue].self, from: data)["object"]?.stringValue else {{
            return
        }}
        let reference = try #require(Stripe.Ref.named(name) as? any Stripe.ResourceReference.Type, "\\(name) has no model")
        #expect(ObjectIdentifier(model(of: reference)) == ObjectIdentifier(type), "\\(name) has the wrong model")
    }}

{cases}}}
''')
_gen.swift_format([TEST_FILE])
print("FixtureDecodingTests.swift written")
