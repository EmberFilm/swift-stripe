#!/usr/bin/env python3
"""Reports how far the models are from Stripe's OpenAPI spec.

Fails when there is an unacknowledged gap. Every property is optional, so a field Stripe added and
the models lack is dropped on decode without a word, and one it moved is always nil. This turns
both into a number, for the generated models and the hand-written `Event` alike.

    curl -sSLO https://raw.githubusercontent.com/stripe/openapi/$STRIPE_OPENAPI_COMMIT/openapi/spec3.sdk.json
    Scripts/model-drift.py spec3.sdk.json

"missing" = in the spec, not on the Swift type: the value is dropped on decode.
"stale"   = on the Swift type, not in the spec: the property is always nil.

Known blind spot: this reads property declarations, not `CodingKeys`. Where a type declares an
explicit `CodingKeys`, a property missing from it compiles, reports zero drift here, and still
decodes to nil forever. Adding a field is therefore not done until it is decoded in
Tests/StripeTests/AddedFieldDecodingTests.swift — and note that most of these types have no
`CodingKeys` of their own, so a case added to the first block in the file usually lands on a
nested type instead.
"""
import importlib.util as _ilu
import json
import pathlib
import re
import sys


def camel(key: str) -> str:
    """The wire key as JSONDecoder.convertFromSnakeCase and the generator both spell it.

    Comparing on this side is exact; reversing a camelCase name is not — `ssnLast4Provided`
    cannot know that the spec wrote `ssn_last_4_provided`.
    """
    parts = key.split("_")
    return parts[0] + "".join(w[:1].upper() + w[1:] for w in parts[1:])


def swift_fields(path: pathlib.Path, struct: str) -> set[str]:
    src = path.read_text()
    start = re.search(rf"^( *)public struct {struct}\b", src, re.M)
    if not start:
        raise ValueError(f"no struct {struct} in {path}")
    indent = len(start.group(1)) + 4
    body = whole = src[start.start():]
    cut = body.find("public init(")
    body = body[:cut] if cut > 0 else body
    # `let` as well as `var`: immutable ids are declared `public let id: ID`.
    # `public var `type`: …` — a keyword used as a property name is back-ticked.
    names = set(re.findall(r"public (?:var|let) `?(\w+)`?\s*:", body))
    names |= set(re.findall(r"public (?:var|let) `?(\w+)`?\s*$", body, re.M))
    # A type-discriminated resource carries its payload properties as the cases of `Details`.
    # The root's own enum sits one level inside the struct; nested structs' are deeper.
    m = re.search(rf"^ {{{indent}}}public indirect enum (?:Details|Kind): Hashable, Sendable \{{\n(.*?)\n\s+fileprivate init\(type:",
                  whole, re.S | re.M)
    if m:
        names |= set(re.findall(r"case `?(\w+)`?\(", m.group(1)))
        names.discard("unknown")
    names.discard("details")
    return names


# Properties this package adds on purpose, which will never appear in the spec.
INTENTIONAL_EXTRA: dict[str, set[str]] = {
    "event": {"raw_type"},
}

# Spec fields deliberately not modelled, with the reason. Anything here is excluded from the
# drift count, so the number means "unacknowledged gap" rather than "gap".
ACKNOWLEDGED_MISSING: dict[str, dict[str, str]] = {}

_spec = _ilu.spec_from_file_location("gen", pathlib.Path(__file__).with_name("generate-models.py"))
_gen = _ilu.module_from_spec(_spec)
_spec.loader.exec_module(_gen)
# schema name, model file, struct name
# Every generated resource, from the generator's own list, plus the one hand-written resource.
_places = _gen.layout()
TARGETS = [(name, "Sources/" + _gen.place(name, _places[name], "Models"), path.lstrip("/").split(".")[-1])
           for name, path in _gen.RESOURCES.items()]
TARGETS.append(("event", "Sources/" + _gen.place("event", ("Events", "Event"), "Models"), "Event"))


def main() -> int:
    if len(sys.argv) < 2:
        print(__doc__)
        return 2
    spec = json.load(open(sys.argv[1]))
    schemas = spec["components"]["schemas"]
    print(f"spec version {spec['info']['version']}  ({len(schemas)} schemas)\n")
    print(f"{'schema':<20}{'spec':>5}{'model':>7}{'missing':>9}{'stale':>7}   detail")
    print("-" * 100)
    worst = 0
    for name, path, struct in TARGETS:
        schema = schemas.get(name)
        if schema is None:
            print(f"{name:<20}    schema not found in spec")
            worst += 1
            continue
        spec_fields = {camel(k) for k in schema.get("properties", {}).keys()}
        try:
            model = swift_fields(pathlib.Path(path), struct)
        except (OSError, ValueError):
            print(f"{name:<20}    could not parse {path}")
            worst += 1      # an unread model is an unchecked one, not a clean one
            continue
        missing = sorted(spec_fields - model - {camel(k) for k in ACKNOWLEDGED_MISSING.get(name, {})})
        stale = sorted(
            model - spec_fields
            - {camel(k) for k in INTENTIONAL_EXTRA.get(name, set())}
        )
        worst += len(missing) + len(stale)
        detail = ", ".join(missing[:4]) + ("…" if len(missing) > 4 else "")
        print(f"{name:<20}{len(spec_fields):>5}{len(model):>7}{len(missing):>9}{len(stale):>7}   {detail}")
    print()
    if worst:
        print(f"{worst} unacknowledged gap(s). Model them, or record the reason in "
              f"ACKNOWLEDGED_MISSING.")
    else:
        print("No unacknowledged drift.")
    return 1 if worst else 0


if __name__ == "__main__":
    sys.exit(main())
