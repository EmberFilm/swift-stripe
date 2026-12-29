#!/usr/bin/env python3
"""Generates Swift model types from Stripe's OpenAPI spec.

    Scripts/generate-models.py spec3.sdk.json            # emit into Sources/*/Models
    Scripts/generate-models.py spec3.sdk.json --check    # only report what it cannot map

The generated files are committed; there is no build plugin.

Mapping rules, in the order they apply to a property:

  expandable   listed in the parent's x-expandableFields          @Expandable<Stripe.Ref.T>
               array of such                                       @ExpandableCollection<Stripe.Ref.T>
  resource     $ref to a schema with x-resourceId                  RESOURCE_TYPES[name], or an error
               in a module this one does not depend on             Stripe.Resource<Stripe.Ref.T>
  shared       $ref reached from more than one parent              Stripe.Shared.<Name>
  nested       $ref reached from one parent, or an inline object   nested struct named for the property
  enum         string with an enum of more than one value          nested enum with raw values
  union        anyOf of several $refs, not expandable              first member, and reported
  map          object with additionalProperties                    [String: T]
  free-form    object whose values the spec leaves open            [String: Stripe.JSONValue]
  scalar       string / integer / unix-time / number / boolean     String / Int / Date / Double / Bool
  embedded     a full generated resource inside another             @Boxed, to break reference cycles

Every property is optional except `id`. Coding keys are synthesized (the decoder converts
snake_case, the form encoder produces it); only a union spells its keys out. Formerly: every
property, emitted from the same list — the omission that silently disables decoding cannot
happen here.
"""
from __future__ import annotations

import argparse
from collections import Counter, defaultdict
import json
import pathlib
import re
import subprocess
import sys

# --------------------------------------------------------------------------------------------
# Configuration
# --------------------------------------------------------------------------------------------

# The resources generated, and where they sit under `Stripe`. A leading "/" puts one outside it,
# at the top of its module.
RESOURCES: dict[str, str] = {
    "checkout.session": "Checkout.Session",
    "subscription": "Billing.Subscription",
    "subscription_item": "Billing.Subscription.Item",
    "customer": "Customers.Customer",
    "invoice": "Billing.Invoice",
    "price": "Products.Price",
    "product": "Products.Product",
    "payment_intent": "PaymentIntents.PaymentIntent",
    "charge": "Charges.Charge",
    "invoice_payment": "Billing.Invoice.Payment",
    "application_fee": "Connect.Application.Fee",
    "apps.secret": "Connect.Secret",
    "balance_transaction": "Balance.Transaction",
    "billing.credit_balance_transaction": "Billing.Credit.Balance.Transaction",
    "cash_balance": "Customers.CustomerCashBalance",
    "customer_balance_transaction": "Billing.Customer.Balance.Transaction",
    "dispute": "Disputes.Dispute",
    "invoiceitem": "Billing.Invoice.Item",
    "item": "Checkout.Session.LineItem",
    "person": "Connect.Person",
    "review": "Fraud.Reviews.Review",
    "tax_code": "Tax.Code",
    "test_helpers.test_clock": "Billing.TestClocks.TestClock",
    "token": "Tokens.Token",
    "topup": "Connect.TopUp",
    "bank_account": "/BankAccount",
    "capability": "Connect.Capability",
    "card": "/Card",
    "country_spec": "Connect.CountrySpec",
    "customer_session": "Customers.Customer.Session",
    "ephemeral_key": "EphemeralKey",
    "fee_refund": "Connect.Application.Fee.Refund",
    "file_link": "FileLinks.FileLink",
    "financial_connections.account": "/FinancialConnections.Account",
    "funding_instructions": "/FundingInstructions",
    "identity.verification_report": "/VerificationReport",
    "identity.verification_session": "/VerificationSession",
    "issuing.authorization": "/Authorization",
    "issuing.card": "/IssuingCard",
    "issuing.cardholder": "/Cardholder",
    "issuing.dispute": "/IssuingDispute",
    "issuing.transaction": "/Transaction",
    "payment_method_domain": "PaymentMethodDomain",
    "radar.early_fraud_warning": "Fraud.EarlyFraudWarnings.EarlyFraudWarning",
    "radar.value_list_item": "Fraud.ValueListItems.ValueListItem",
    "reporting.report_run": "/ReportRun",
    "reporting.report_type": "/ReportType",
    "scheduled_query_run": "/ScheduledQueryRun",
    "setup_attempt": "Setup.Attempt",
    "source": "/Source",
    "terminal.configuration": "/TerminalConfiguration",
    "terminal.connection_token": "/TerminalConnectionToken",
    "terminal.reader": "Terminal.Readers.Reader",
    "webhook_endpoint": "/Webhook",
    "account_session": "Connect.Account.Session",
    "balance": "Balance",
    "billing.credit_balance_summary": "Billing.Credit.Balance.Summary",
    "billing_portal.session": "Billing.Customer.Portal.Session",
    "confirmation_token": "/ConfirmationToken",
    "credit_note": "Billing.Credit.Note",
    "file": "Files.File",
    "line_item": "Billing.Invoice.LineItem",
    "login_link": "Connect.Account.LoginLink",
    "mandate": "Mandates.Mandate",
    "payment_method_configuration": "PaymentMethodConfigurations.Configuration",
    "quote": "Billing.Quote",
    "radar.value_list": "Fraud.ValueLists.ValueList",
    "refund": "Refunds.Refund",
    "tax.calculation": "Tax.Calculation",
    "tax_id": "Tax.ID",
    "tax_rate": "Tax.Rate",
    "terminal.location": "Terminal.Locations.Location",
    "transfer_reversal": "Connect.Transfer.Reversal",
    "account": "Connect.Account",
    "billing.credit_grant": "Billing.Credit.Grant",
    "billing_portal.configuration": "Billing.Customer.Portal.Configuration",
    "coupon": "Products.Coupon",
    "forwarding.request": "Forwarding.Request",
    "payment_method": "PaymentMethods.PaymentMethod",
    "payout": "Payouts.Payout",
    "plan": "Billing.Plan",
    "promotion_code": "/Promotion.Code",
    "setup_intent": "Setup.Intent",
    "shipping_rate": "Products.Shipping.Rate",
    "transfer": "Connect.Transfer",
    "payment_link": "PaymentLink",
    "subscription_schedule": "Billing.Subscription.Schedule",
    "reserve.hold": "Reserve.Hold",
    "reserve.plan": "Reserve.Plan",
    "reserve.release": "Reserve.Release",
    "reserve_transaction": "Reserve.Transaction",
    "billing.alert_triggered": "Billing.AlertTriggered",
    "financial_connections.authorization": "/FinancialConnections.Authorization",
    "issuing.token": "Issuing.Token",
    "payment_record": "PaymentRecord",
    "source_mandate_notification": "/SourceMandateNotification",
    "entitlements.active_entitlement_summary": "Entitlements.ActiveEntitlementSummary",
    "tax_deducted_at_source": "/TaxDeductedAtSource",
    "connect_collection_transfer": "Connect.CollectionTransfer",
    "climate.order": "Climate.Order",
    "climate.product": "Climate.Product",
    "tax.settings": "Tax.Settings",
    "tax.transaction": "Tax.Transaction",
    "financial_connections.session": "/FinancialConnections.Session",
    "financial_connections.transaction": "/FinancialConnections.Transaction",
    "entitlements.feature": "Entitlements.Feature",
    "treasury.transaction": "Treasury.Transaction",
    "treasury.credit_reversal": "Treasury.CreditReversal",
    "treasury.debit_reversal": "Treasury.DebitReversal",
    "treasury.financial_account": "Treasury.FinancialAccount",
    "treasury.financial_account_features": "Treasury.FinancialAccountFeatures",
    "treasury.inbound_transfer": "Treasury.InboundTransfer",
    "treasury.outbound_payment": "Treasury.OutboundPayment",
    "treasury.outbound_transfer": "Treasury.OutboundTransfer",
    "treasury.received_credit": "Treasury.ReceivedCredit",
    "treasury.received_debit": "Treasury.ReceivedDebit",
    "treasury.transaction_entry": "Treasury.TransactionEntry",
    "billing.alert": "Billing.Alert",
    "billing.feedback_option": "Billing.FeedbackOption",
    "billing.meter": "Billing.Meter",
    "billing.meter_event": "Billing.MeterEvent",
    "billing.meter_event_adjustment": "Billing.MeterEventAdjustment",
    "billing.meter_event_summary": "Billing.MeterEventSummary",
    "invoice_rendering_template": "Billing.InvoiceRenderingTemplate",
    "credit_note_line_item": "Billing.CreditNoteLineItem",
    "tax.association": "Tax.Association",
    "tax.calculation_line_item": "Tax.CalculationLineItem",
    "tax.registration": "Tax.Registration",
    "tax.transaction_line_item": "Tax.TransactionLineItem",
    "issuing.personalization_design": "Issuing.PersonalizationDesign",
    "issuing.physical_bundle": "Issuing.PhysicalBundle",
    "climate.supplier": "Climate.Supplier",
    "entitlements.active_entitlement": "Entitlements.ActiveEntitlement",
    "radar.payment_evaluation": "Fraud.PaymentEvaluation",
    "terminal.onboarding_link": "Terminal.OnboardingLink",
    "financial_connections.account_owner": "/FinancialConnections.AccountOwner",
    "account_link": "Connect.AccountLink",
    "apple_pay_domain": "ApplePayDomain",
    "balance_settings": "BalanceSettings",
    "exchange_rate": "ExchangeRate",
    "payment_attempt_record": "PaymentAttemptRecord",
    "product_feature": "Products.ProductFeature",
    "source_transaction": "SourceTransaction",
    "customer_cash_balance_transaction": "Customers.CashBalanceTransaction",
    # not resources to Stripe, but events carry them and other objects expand to them
    "application": "Connect.Application",
    "discount": "Products.Discount",
    # new in 2026-09-30.endive
    "apps.install": "Connect.AppInstall",
    "product_catalog.trial_offer": "Products.TrialOffer",
    "tax.location": "Tax.Location",
    "three_d_secure.authentication": "ThreeDSecure.Authentication",
}

# Schemas that carry x-resourceId but are sub-objects of one parent, not standalone
# resources. Generated as nested types rather than mapped.
INLINE_RESOURCES: set[str] = {
    "payment_intent_amount_details_line_item",
}

# The Swift type each resource or resource union resolves to. A resource's follows from its place in
# RESOURCES; these are the rest. Anything with an x-resourceId and no type is an error, never a guess.
RESOURCE_TYPES: dict[str, str] = {
    "event": "Stripe.Events.Event",
    "deleted_discount": "Stripe.Products.Discount",
    "payment_source": "Stripe.PaymentSource",
    "external_account": "Stripe.ExternalAccount",
    "balance_transaction_source": "Stripe.BalanceTransactionSource",
    "deleted_external_account": "Stripe.DeletedExternalAccount",
}

# Schemas that are `anyOf` several resources, told apart by `object`: generated as enums.
UNION_RESOURCES: dict[str, str] = {
    "payment_source": "PaymentSource",
    "external_account": "ExternalAccount",
    "balance_transaction_source": "BalanceTransactionSource",
    "deleted_external_account": "DeletedExternalAccount",
}

for _name, _path in RESOURCES.items():
    RESOURCE_TYPES[_name] = _path.lstrip("/") if _path.startswith("/") else f"Stripe.{_path}"

# Types the generator emits; a resource embedded by value in another is boxed to break cycles.
GENERATED_TYPES: set[str] = {RESOURCE_TYPES[n] for n in list(RESOURCES) + list(UNION_RESOURCES) if n in RESOURCE_TYPES}

# Enumerations a response must never be rejected for. Stripe adds error codes outside its API
# versions, and an error that failed to decode would lose its message along with its code.
OPEN_ENUMS: dict[str, set[str]] = {
    "api_errors": {"Code", "Type"},
}

# Non-resource schemas that already have a hand-written shared type worth reusing.
SHARED_TYPES: dict[str, str] = {
    "address": "Address",
    "shipping": "ShippingLabel",
}

# --------------------------------------------------------------------------------------------
# Modules
# --------------------------------------------------------------------------------------------

# Where a resource lives: its model, requests and client are one module, so an application
# compiles only the parts of the API it uses. A namespace (`Billing.Invoice`) belongs to one
# module; a resource with no namespace is placed by its schema's dotted prefix, or by name.
CORE_MODULE = "StripeCore"
MODULE_BY_NAMESPACE: dict[str, str] = {
    "Balance": "StripePayments",
    "Billing": "StripeBilling",
    "Charges": "StripePayments",
    "Checkout": "StripeCheckout",
    "Climate": "StripeClimate",
    "Connect": "StripeConnect",
    "Customers": "StripeCustomers",
    "Disputes": "StripePayments",
    "Entitlements": "StripeEntitlements",
    "Events": "StripeWebhooks",
    "FileLinks": "StripeFiles",
    "Files": "StripeFiles",
    "FinancialConnections": "StripeFinancialConnections",
    "Forwarding": "StripeForwarding",
    "Fraud": "StripeRadar",
    "Issuing": "StripeIssuing",
    "Mandates": "StripePaymentMethods",
    "PaymentIntents": "StripePayments",
    "PaymentMethodConfigurations": "StripePaymentMethods",
    "PaymentMethods": "StripePaymentMethods",
    "Payouts": "StripePayments",
    "Products": "StripeProducts",
    "Promotion": "StripeProducts",
    "Refunds": "StripePayments",
    "Reserve": "StripePayments",
    "Setup": "StripePayments",
    "Tax": "StripeTax",
    "Terminal": "StripeTerminal",
    "ThreeDSecure": "StripePayments",
    "Tokens": "StripePaymentMethods",
    "Treasury": "StripeTreasury",
}
MODULE_BY_PREFIX: dict[str, str] = {
    "identity": "StripeIdentity",
    "issuing": "StripeIssuing",
    "reporting": "StripeReporting",
    "terminal": "StripeTerminal",
}
MODULE_BY_RESOURCE: dict[str, str] = {
    "apple_pay_domain": "StripePaymentMethods",
    "balance": "StripePayments",
    "balance_settings": "StripePayments",
    "balance_transaction_source": "StripePayments",
    "bank_account": "StripePaymentMethods",
    "card": "StripePaymentMethods",
    "confirmation_token": "StripePayments",
    "deleted_external_account": "StripePaymentMethods",
    "ephemeral_key": "StripeCustomers",
    "event": "StripeWebhooks",
    "exchange_rate": "StripePayments",
    "external_account": "StripePaymentMethods",
    "funding_instructions": "StripeCustomers",
    "payment_attempt_record": "StripePayments",
    "payment_link": "StripeCheckout",
    "payment_method_domain": "StripePaymentMethods",
    "payment_record": "StripePayments",
    "payment_source": "StripePaymentMethods",
    "scheduled_query_run": "StripeReporting",
    "source": "StripePaymentMethods",
    "source_mandate_notification": "StripePaymentMethods",
    "source_transaction": "StripePaymentMethods",
    "tax_deducted_at_source": "StripePayments",
    "webhook_endpoint": "StripeWebhooks",
}


def module_for(resource: str) -> str:
    """The module a resource belongs to."""
    if resource in MODULE_BY_RESOURCE:
        return MODULE_BY_RESOURCE[resource]
    path = RESOURCES.get(resource, "").lstrip("/")
    if "." in path:
        return MODULE_BY_NAMESPACE[path.split(".")[0]]
    prefix = resource.split(".")[0] if "." in resource else ""
    if prefix not in MODULE_BY_PREFIX:
        raise SystemExit(f"{resource}: no module; add it to MODULE_BY_RESOURCE or MODULE_BY_NAMESPACE")
    return MODULE_BY_PREFIX[prefix]


_dependencies: dict[str, list[str]] = {}


def module_dependencies() -> dict[str, list[str]]:
    """target -> the package's own targets it depends on, from Package.swift. The manifest is the
    one place dependencies are stated: it decides what a generated file imports, and which
    resources it can name outright rather than through `Stripe.Resource`."""
    if not _dependencies:
        dumped = subprocess.run(["swift", "package", "dump-package"], cwd=REPO, check=True, capture_output=True, text=True)
        package = json.loads(dumped.stdout)
        targets = {t["name"] for t in package["targets"]}
        for t in package["targets"]:
            _dependencies[t["name"]] = sorted(d["byName"][0] for d in t["dependencies"] if "byName" in d and d["byName"][0] in targets)
    return _dependencies


def visible_modules(module: str) -> set[str]:
    """The module and everything it depends on, directly or not."""
    dependencies = module_dependencies()
    if module not in dependencies:
        raise SystemExit(f"{module} is not a target in Package.swift; add it, and its dependencies, there")
    seen: set[str] = set()
    pending = [module]
    while pending:
        m = pending.pop()
        if m not in seen:
            seen.add(m)
            pending += dependencies[m]
    return seen


def module_imports(module: str, *extra: str) -> str:
    """The import block of a generated file in `module`."""
    visible_modules(module)     # reports a module the manifest does not declare
    return "".join(f"import {n}\n" for n in sorted({*extra, *module_dependencies()[module]}))


def placeholder(resource: str) -> str:
    """The placeholder in `Stripe.Ref` that stands for a resource's type."""
    return pascal(resource.replace(".", "_"))


SWIFT_KEYWORDS = {
    "type", "self", "default", "operator", "protocol", "class", "struct", "enum", "func", "var",
    "let", "in", "is", "as", "where", "return", "case", "import", "init", "Type", "extension",
    "static", "public", "private", "internal", "true", "false", "nil", "switch", "if", "else",
    "for", "while", "repeat", "do", "try", "throws", "throw", "catch", "guard", "defer",
    "break", "continue", "fallthrough", "super", "subscript", "associatedtype", "typealias",
    "inout", "rethrows", "some", "any",
}

# --------------------------------------------------------------------------------------------
# Naming
# --------------------------------------------------------------------------------------------


def camel(name: str) -> str:
    parts = re.split(r"[_\-.]", name)
    parts = [p for p in parts if p]
    if not parts:
        return "value"
    head, *rest = parts
    out = head + "".join(p[:1].upper() + p[1:] for p in rest)
    if out[0].isdigit():
        out = "_" + out
    return out


def pascal(name: str) -> str:
    c = camel(name)
    return c[:1].upper() + c[1:]


def ident(name: str) -> str:
    return f"`{name}`" if name in SWIFT_KEYWORDS else name


def enum_case(value: str) -> str:
    """A Swift case name for a spec enum value; the raw value is always emitted alongside."""
    c = camel(value)
    if not c.strip("_") or not re.match(r"^[A-Za-z]", c.lstrip("_")):
        # nothing usable survives ("_", "-", a bare digit): name it for its raw text
        c = "value" + re.sub(r"\W", "_", value) or "empty"
    elif not re.match(r"^[A-Za-z_]", c):
        c = "_" + c
    return ident(c)


def doc(description: str | None) -> str | None:
    if not description:
        return None
    text = re.sub(r"\[([^\]]+)\]\([^)]+\)", r"\1", description)   # [text](url) -> text
    text = re.sub(r"\s+", " ", text).strip()
    text = re.sub(r"^\([^)]*\)\s*", "", text)                     # "(For tokenized numbers only.) The …"
    first = re.split(r"(?<=[.!?])[\"')\]]*\s", text, maxsplit=1)[0]   # a sentence may close with a quote
    if len(first) > 118:
        first = first[:118].rsplit(" ", 1)[0].rstrip(",;:")
        if first.count('"') % 2:                                    # do not cut inside a quotation
            first = first[:first.rfind('"')].rstrip(" ,;:")
    if first.endswith(('."', ".'")):                                  # `set to "user."` -> `set to "user".`
        first = first[:-2] + first[-1] + "."
    return first if first.endswith((".", "!", "?")) else first + "."

# --------------------------------------------------------------------------------------------
# Spec walking
# --------------------------------------------------------------------------------------------


class Generator:
    def __init__(self, spec: dict, only: set[str] | None = None):
        self.ns = "Stripe"
        self.only = only
        self.schemas: dict = spec["components"]["schemas"]
        self.version: str = spec["info"]["version"]
        self.unmapped: set[str] = set()
        self.unions: list[str] = []
        # schema name -> set of parents that reach it, for shared-type detection
        self.ref_parents: dict[str, set[str]] = defaultdict(set)
        self.ref_prop_names: dict[str, Counter] = defaultdict(Counter)
        # the module being emitted: what it depends on decides which resources it can name
        self.module = CORE_MODULE

    def ref_name(self, node: dict) -> str | None:
        if "$ref" in node:
            return node["$ref"].split("/")[-1]
        return None

    def is_resource(self, name: str) -> bool:
        return ("x-resourceId" in self.schemas.get(name, {}) or name in RESOURCES) and name not in INLINE_RESOURCES

    # ---- pass 1: discover which nested schemas are shared -------------------------------

    def survey(self, name: str, parent: str, seen: set[str]) -> None:
        schema = self.schemas[name]
        for prop, node in schema.get("properties", {}).items():
            for ref in self.refs_in(node):
                if self.is_resource(ref) or ref in SHARED_TYPES:
                    continue
                self.ref_parents[ref].add(parent)
                self.ref_prop_names[ref][prop] += 1
                if ref not in seen:
                    seen.add(ref)
                    self.survey(ref, parent, seen)

    @staticmethod
    def offers_id(node: dict) -> bool:
        """True when the schema is `anyOf: [string, $ref …]` — an id that may be expanded.

        Stripe's x-expandableFields lists every object-valued property, including plain nested
        objects such as `address`, so membership alone does not mean the value can be an id.
        """
        if node.get("type") == "array":
            node = node.get("items", {})
        return any(m.get("type") == "string" for m in node.get("anyOf", []))

    def refs_in(self, node: dict) -> list[str]:
        out = []
        if "$ref" in node:
            out.append(self.ref_name(node))
        for member in node.get("anyOf", []):
            if "$ref" in member:
                out.append(self.ref_name(member))
        if node.get("type") == "array":
            out += self.refs_in(node.get("items", {}))
        if node.get("type") == "object" and isinstance(node.get("additionalProperties"), dict):
            out += self.refs_in(node["additionalProperties"])
        return out

    def is_shared(self, ref: str) -> bool:
        return len(self.ref_parents.get(ref, ())) > 1

    def shared_type_name(self, ref: str) -> str:
        # Prefer the property name every parent agrees on. Several distinct schemas can share a
        # property name (`mandate_options` under each payment method), so a name already claimed
        # by another schema falls back to the schema name, which is unique by construction.
        if ref in self.shared_names_by_ref:
            return self.shared_names_by_ref[ref]
        names = self.ref_prop_names[ref]
        candidate = pascal(next(iter(names))) if len(names) == 1 else pascal(ref.replace(".", "_"))
        if self.shared_refs_by_name.get(candidate, ref) != ref:
            candidate = pascal(ref.replace(".", "_"))
        assert self.shared_refs_by_name.get(candidate, ref) == ref, (candidate, ref)
        self.shared_refs_by_name[candidate] = ref
        self.shared_names_by_ref[ref] = candidate
        return candidate

    # ---- pass 2: emit ---------------------------------------------------------------------

    def resolve(self, node: dict, prop: str, parent_expandable: set[str], owner: "Struct") -> "Field":
        """Turns one property schema into a Swift field."""
        name = camel(prop)
        description = doc(node.get("description"))
        expandable = prop in parent_expandable and self.offers_id(node)

        # arrays
        if node.get("type") == "array":
            items = node.get("items", {})
            item_refs = [r for r in self.refs_in(items) if r]
            if expandable and item_refs:
                return Field(name, prop, "[String]", description,
                             wrapper=f"@ExpandableCollection<{self.reference_for(item_refs[0], prop, owner)}>",
                             collection_wrapper=True)
            elem = self.element_type(items, prop, owner)
            return Field(name, prop, f"[{elem}]", description)

        # expandable single
        if expandable:
            refs = [r for r in self.refs_in(node) if r]
            if refs:
                return Field(name, prop, "String", description,
                             wrapper=f"@Expandable<{self.reference_for(refs[0], prop, owner)}>", id_wrapper=True)

        swift_type = self.element_type(node, prop, owner)
        # A full resource embedded by value in another resource: box it, since these are the
        # references that form cycles (PaymentIntent -> ApiErrors -> PaymentIntent).
        boxed = node.get("type") != "array" and swift_type in RESOURCE_TYPES.values() \
            and swift_type in GENERATED_TYPES
        return Field(name, prop, swift_type, description,
                     wrapper="@Boxed" if boxed else None, boxed=boxed)

    def element_type(self, node: dict, prop: str, owner: "Struct") -> str:
        ref = self.ref_name(node)
        if ref:
            return self.type_for_ref(ref, prop, owner)
        if node.get("type") == "array":
            # reached for map values and nested arrays; a property-level array is handled by
            # resolve(), which also decides whether it is an expandable collection
            return f"[{self.element_type(node.get('items', {}), prop, owner)}]"

        members = [m for m in node.get("anyOf", []) if "$ref" in m]
        if members:
            if len(members) > 1:
                refs = {self.ref_name(m) for m in members}
                for union in UNION_RESOURCES:
                    if refs <= self.union_alternatives(union):
                        return self.type_for_ref(union, prop, owner)
                self.unions.append(f"{owner.path}.{prop}: {sorted(refs)}")
            return self.type_for_ref(self.ref_name(members[0]), prop, owner)

        t = node.get("type")
        if t == "string":
            if node.get("format") == "currency":
                return "Stripe.Currency"
            enum = node.get("enum")
            if enum and len(enum) > 1:
                owner.enums.append(Enum(pascal(prop), enum, doc(node.get("description"))))
                return pascal(prop)
            return "String"
        if t == "integer":
            return "Date" if node.get("format") == "unix-time" else "Int"
        if t == "number":
            return "Double"
        if t == "boolean":
            return "Bool"
        if t == "object":
            if "properties" in node:
                nested = self.build_struct(pascal(prop), node, f"{owner.path}.{pascal(prop)}")
                owner.nested.append(nested)
                return pascal(prop)
            extra = node.get("additionalProperties")
            if isinstance(extra, dict) and extra:
                return f"[String: {self.element_type(extra, prop, owner)}]"
            return "[String: Stripe.JSONValue]"
        return "String"

    @staticmethod
    def qualified(hand_type: str) -> str:
        """Hand types are named as they resolve from inside `Stripe`.

        The module and the root enum share the name `Stripe`, and inside the module the enum
        shadows the module completely, so a top-level type cannot be reached as `Stripe.X`. A
        bare name is right unless a nested namespace shadows it — then RESOURCE_TYPES must name
        a type that lives under the enum, as `cash_balance` does.
        """
        return hand_type

    def type_for_ref(self, ref: str, prop: str, owner: "Struct") -> str:
        if ref in UNION_RESOURCES or self.is_resource(ref):
            if ref not in RESOURCE_TYPES:
                self.unmapped.add(ref)
                return "String"
            return self.resource_type(ref)
        if ref in SHARED_TYPES:
            return self.qualified(SHARED_TYPES[ref])
        if self.is_shared(ref):
            name = self.shared_type_name(ref)
            self.emit_shared(ref, name)
            return f"Stripe.Shared.{name}"
        nested = self.build_struct(pascal(prop), self.schemas[ref], f"{owner.path}.{pascal(prop)}")
        owner.nested.append(nested)
        return pascal(prop)

    def resource_type(self, ref: str) -> str:
        """A resource's type as the module being emitted can name it: the model itself when the
        module sees the one that declares it, otherwise `Stripe.Resource` over its placeholder."""
        if module_for(live_resource(ref)) in visible_modules(self.module):
            return self.qualified(RESOURCE_TYPES[ref])
        return f"Stripe.Resource<Stripe.Ref.{placeholder(live_resource(ref))}>"

    def reference_for(self, ref: str, prop: str, owner: "Struct") -> str:
        """What stands for an expandable field's object. Always the placeholder for a resource, so
        the property reads the same wherever the resource is modelled; an object that is not a
        resource is its own reference."""
        if ref in UNION_RESOURCES or self.is_resource(ref):
            if ref not in RESOURCE_TYPES:
                self.unmapped.add(ref)
            return f"Stripe.Ref.{placeholder(live_resource(ref))}"
        t = self.type_for_ref(ref, prop, owner)
        if self.is_shared(ref):
            self.shared_references.add(ref)
        else:
            owner.nested[-1].is_reference = True
        return t

    def shared_home(self, ref: str) -> str:
        """The module that declares a shared type: the one deepest in the package that every
        module using the type can see, so only what nothing else could hold lands in the core."""
        users = {module_for(parent) for parent in self.ref_parents[ref]}
        common = set.intersection(*(visible_modules(m) for m in users))
        return max(common, key=lambda m: (len(visible_modules(m)), m))

    def emit_shared(self, ref: str, name: str) -> None:
        if ref in self.shared_done:
            return
        self.shared_done[ref] = None   # reserve first: shared types can reference each other
        outer, self.module = self.module, self.shared_home(ref)
        self.shared_done[ref] = built = self.build_struct(name, self.schemas[ref], f"Stripe.Shared.{name}")
        for enum in built.enums:
            enum.open = enum.name in OPEN_ENUMS.get(ref, set())
        self.module = outer

    def build_struct(self, name: str, schema: dict, path: str, root: bool = False) -> "Struct":
        s = Struct(name, path, doc(schema.get("description")))
        expandable = set(schema.get("x-expandableFields", []))
        required = set(schema.get("required", []))
        for prop, node in schema.get("properties", {}).items():
            # Half the package keys on `Resource.ID`, so a root resource always gets the alias.
            # Whether `id` itself is optional follows the spec: an upcoming-invoice preview has
            # none, which is why `invoice` does not list it as required.
            if prop == "id" and (root or "id" in required):
                s.has_id = True
                s.id_optional = "id" not in required
                continue
            if prop == "object" and "object" in required:
                # the discriminator Stripe always sends; hand unions switch on it directly
                s.has_object = True
                continue
            s.fields.append(self.resolve(node, prop, expandable, s))
        self.detect_union(s, schema)
        return s

    def union_alternatives(self, union: str) -> set[str]:
        return {self.ref_name(a) for a in self.schemas[union].get("anyOf", []) if "$ref" in a}

    def detect_union(self, s: "Struct", schema: dict) -> None:
        """A required `type` string beside object-valued properties named after its values —
        `payment_method_details`, `payment_method`, `next_action` — is one payload chosen by
        `type`: those properties become the cases of a `Details` enum."""
        props = schema.get("properties", {})
        t = props.get("type")
        if not isinstance(t, dict) or t.get("type") != "string" or "type" not in schema.get("required", []):
            return

        def is_object(v: dict) -> bool:
            return "$ref" in v or v.get("type") == "object" or \
                any("$ref" in a or a.get("type") == "object" for a in v.get("anyOf", []))
        enum = t.get("enum")
        wires = [p for p, v in props.items() if p != "type" and is_object(v) and (enum is None or p in enum)]
        if len(wires) < 3:
            return
        by_wire = {f.wire: f for f in s.fields}
        cases = [by_wire[w] for w in wires if w in by_wire]
        s.fields = [f for f in s.fields if f.wire not in wires]
        keywords = [v for v in (enum or []) if v not in wires]
        taken = {e.name for e in s.enums} | {n.name for n in s.nested}
        s.union = Union("Details" if "Details" not in taken else "Kind", cases, keywords, enum is None)

    def render_union_resource(self, union: str, name: str) -> str:
        self.module = module_for(union)
        alts = []
        for alt in sorted(self.union_alternatives(union)):
            deleted = alt.startswith("deleted_")
            base = alt[len("deleted_"):] if deleted else alt
            if base in RESOURCE_TYPES:
                t = self.resource_type(base)
            else:
                self.unions.append(f"{union}: alternative {alt} has no Swift type; decodes as .unknown")
                continue
            wire = self.schemas[alt]["properties"]["object"]["enum"][0]
            alts.append((camel(base), wire, f"DeletedObject<{t}>" if deleted else t))
        d = doc(self.schemas[union].get("description"))
        out = self.header() + f"extension {self.ns} {{\n"
        if d:
            out += f"    /// {d}\n"
        out += f"    public indirect enum {name}: Codable, Hashable, Sendable {{\n"
        for case, _, t in alts:
            out += f"        case {ident(case)}({t})\n"
        out += "        case unknown(object: String)\n\n"
        for case, _, t in alts:
            out += f"        public var {ident(case)}: {t}? {{ if case .{ident(case)}(let value) = self {{ return value }}; return nil }}\n"
        out += "\n        private enum CodingKeys: String, CodingKey {\n            case object\n        }\n\n"
        out += "        public init(from decoder: any Decoder) throws {\n"
        out += "            let object = try decoder.container(keyedBy: CodingKeys.self).decode(String.self, forKey: .object)\n"
        out += "            switch object {\n"
        for case, wire, t in alts:
            out += f'            case "{wire}": self = .{ident(case)}(try {t}(from: decoder))\n'
        out += "            default: self = .unknown(object: object)\n            }\n        }\n\n"
        out += "        public func encode(to encoder: any Encoder) throws {\n            switch self {\n"
        for case, _, _ in alts:
            out += f"            case .{ident(case)}(let value): try value.encode(to: encoder)\n"
        out += "            case .unknown(let object):\n                var container = encoder.container(keyedBy: CodingKeys.self)\n"
        out += "                try container.encode(object, forKey: .object)\n            }\n        }\n    }\n}\n"
        return out + self.render_reference(union, f"Stripe.{name}")

    def header(self) -> str:
        return HEADER.format(imports=import_block(module_imports(self.module)))

    def render_reference(self, resource: str, swift_type: str) -> str:
        """Conforms a resource's placeholder to the type it stands for. Kept in the model's own
        file, so that a program linking the model links the conformance with it."""
        if "." not in swift_type:       # a module-level type can share its placeholder's name
            swift_type = f"{self.module}.{swift_type}"
        return f"\nextension Stripe.Ref.{placeholder(resource)}: Stripe.ResourceReference {{\n" \
               f"    public typealias Model = {swift_type}\n}}\n"

    def event_objects(self) -> set[str]:
        """Every schema some event carries as its object."""
        found: set[str] = set()
        for schema in self.schemas.values():
            if "x-stripeEvent" in schema:
                found.update(self.refs_in(schema["properties"].get("object", {})))
        return found

    def render_references(self) -> str:
        """`Stripe.Ref`: a placeholder per resource, and the one each `object` value names."""
        self.module = CORE_MODULE
        self.unmapped |= self.event_objects() - RESOURCES.keys() - UNION_RESOURCES.keys()
        out = self.header() + f"extension {self.ns} {{\n"
        out += "    /// A placeholder for each resource Stripe documents.\n    ///\n"
        out += "    /// The module that models a resource conforms its placeholder to\n"
        out += "    /// ``Stripe/ResourceReference``; see ``Stripe/Resource``.\n    public enum Ref {\n"
        for name in sorted(map(placeholder, [*RESOURCES, *UNION_RESOURCES])):
            out += f"        public enum {ident(name)} {{}}\n"
        out += "    }\n}\n\nextension Stripe.Ref {\n"
        out += "    /// The placeholder for the resource whose `object` is `name`.\n"
        out += "    package static func named(_ name: String) -> Any.Type? {\n        switch name {\n"
        wires: dict[str, str] = {}
        for resource in RESOURCES:
            wire = self.schemas[resource].get("properties", {}).get("object", {}).get("enum", [None])[0]
            if wire:
                assert wire not in wires, f"{resource} and {wires[wire]} are both `{wire}`"
                wires[wire] = resource
        for wire, resource in sorted(wires.items()):
            out += f'        case "{wire}": {ident(placeholder(resource))}.self\n'
        out += "        default: nil\n        }\n    }\n}\n"
        return out

    def render_event_type(self) -> str:
        names = sorted(n for n, sc in self.schemas.items() if "x-stripeEvent" in sc)
        self.module = module_for("event")
        out = self.header()
        out += f"extension {self.ns}.Events.Event {{\n"
        out += "    /// Every event type Stripe documents.\n    ///\n"
        out += "    /// An event of a newer type decodes with `type == nil` and its `rawType` set.\n"
        out += "    public enum `Type`: String, Codable, Hashable, Sendable {\n"
        for n in names:
            out += f'        case {enum_case(n)} = "{n}"\n'
        out += "    }\n}\n"
        return out

    def run(self) -> dict[str, str]:
        self.shared_done: dict[str, "Struct | None"] = {}
        self.shared_refs_by_name: dict[str, str] = {}
        self.shared_names_by_ref: dict[str, str] = {}
        self.shared_references: set[str] = set()
        # The survey always covers every resource, whatever --only emits: which schemas count as
        # shared, and what they are named, must not depend on which subset is being written.
        for name in RESOURCES:
            self.survey(name, name, set())
        if self.only:
            # Shared types are built on demand as resources reference them; with a subset emitted,
            # build every shared type up front so the Shared file is complete and stable.
            for ref, parents in list(self.ref_parents.items()):
                if len(parents) > 1:
                    self.module = self.shared_home(ref)
                    self.type_for_ref(ref, next(iter(self.ref_prop_names[ref])), Struct("_", "_", None))
        files: dict[str, str] = {}
        places = layout()
        for name, swift_path in RESOURCES.items():
            if self.only and name not in self.only:
                continue
            path = swift_path.lstrip("/")
            self.module = module_for(name)
            root = self.build_struct(path.split(".")[-1], self.schemas[name],
                                     path if swift_path.startswith("/") else f"{self.ns}.{path}", root=True)
            files[place(name, places[name], "Models")] = self.render_resource(name, swift_path, root)
        for union, name in UNION_RESOURCES.items():
            if not self.only or union in self.only:
                files[place(union, places[union], "Models")] = self.render_union_resource(union, name)
        files[f"{CORE_MODULE}/Models/Ref.swift"] = self.render_references()
        if not self.only:
            files[place("event", ("Events", "Event.Type"), "Models")] = self.render_event_type()
            self.module = CORE_MODULE
            files[f"{CORE_MODULE}/Models/APIVersion.swift"] = self.header() + \
                f"extension {self.ns} {{\n    /// The Stripe API version the generated models describe; ``StripeConfiguration`` sends\n" \
                f"    /// it as `Stripe-Version` unless told otherwise.\n    public static let generatedAPIVersion = \"{self.version}\"\n}}\n"
        files.update(self.render_shared())
        files.update(self.render_namespaces())
        return files

    # ---- rendering ------------------------------------------------------------------------

    def render_resource(self, schema_name: str, swift_path: str, root: "Struct") -> str:
        # A leading "/" places the resource under a top-level container (`FinancialConnections`
        # is a module-level enum, not `Stripe.FinancialConnections`).
        top_level = swift_path.startswith("/")
        parts = swift_path.lstrip("/").split(".")
        container = ".".join(parts[:-1]) if top_level else \
            self.ns + ("." + ".".join(parts[:-1]) if len(parts) > 1 else "")
        if not container:
            # "/Webhook": a module-level struct, the way the hand sources declared it
            return self.header() + root.render(indent="") + self.render_reference(schema_name, swift_path.lstrip("/"))
        body = root.render(indent="    ")
        return self.header() + f"extension {container} {{\n{body}}}\n" + \
            self.render_reference(schema_name, ".".join(parts) if top_level else f"{self.ns}.{'.'.join(parts)}")

    def render_shared(self) -> dict[str, str]:
        """The schemas reached from more than one resource, a file in each module that holds some."""
        files: dict[str, str] = {}
        by_module: dict[str, list[tuple[str, "Struct"]]] = defaultdict(list)
        for ref, s in sorted(self.shared_done.items(), key=lambda kv: kv[1].name):
            s.is_reference = ref in self.shared_references
            by_module[self.shared_home(ref)].append((ref, s))
        for self.module, shared in by_module.items():
            out = self.header()
            if self.module == CORE_MODULE:
                out += f"extension {self.ns} {{\n    /// Objects more than one resource embeds.\n    public enum Shared {{}}\n}}\n\n"
            for ref, s in shared:
                out += f"// {ref}\nextension {self.ns}.Shared {{\n{s.render(indent='    ')}}}\n\n"
            files[f"{self.module}/Models/Shared.swift"] = out
        return files

    def render_namespaces(self) -> dict[str, str]:
        """The enums resources are nested in (`Stripe.Billing`, `Stripe.Billing.Credit`), in the
        module that owns them, save those a hand-written file there declares as something more."""
        files: dict[str, str] = {}
        resources = {path for path in RESOURCES.values()}
        wanted: dict[str, set[str]] = defaultdict(set)
        containers: dict[str, set[str]] = defaultdict(set)      # "/Promotion.Code": outside `Stripe`
        for name, path in RESOURCES.items():
            parts = path.split(".")
            if not path.startswith("/"):
                wanted[module_for(name)] |= {".".join(parts[:i]) for i in range(1, len(parts))} - resources
            elif len(parts) > 1:
                containers[module_for(name)].add(parts[0].lstrip("/"))
        for self.module in sorted(wanted.keys() | containers.keys()):
            namespaces = wanted[self.module]
            hand = "\n".join(p.read_text() for p in (REPO / "Sources" / self.module).rglob("*.swift") if not is_generated(p))

            def declared(path: str) -> bool:
                *outer, leaf = path.split(".")
                extended = re.escape(".".join([self.ns, *outer]))
                return bool(re.search(rf"^extension {extended} \{{(?:(?!^\}}).)*?^    public (?:enum|struct) {leaf}\b", hand, re.M | re.S))
            by_container: dict[str, list[str]] = defaultdict(list)
            for path in sorted(namespaces):
                if not declared(path):
                    *outer, leaf = path.split(".")
                    by_container[".".join([self.ns, *outer])].append(leaf)
            declarations = [f"public enum {leaf} {{}}\n" for leaf in sorted(containers[self.module])]
            declarations += [f"extension {container} {{\n" + "".join(f"    public enum {leaf} {{}}\n" for leaf in leaves) + "}\n"
                             for container, leaves in sorted(by_container.items())]
            if declarations:
                files[f"{self.module}/Models/Namespaces.swift"] = self.header() + "\n".join(declarations)
        return files


REPO = pathlib.Path(__file__).resolve().parent.parent
MANIFEST = REPO / "Scripts" / "generated-files.txt"


def manifest() -> set[str]:
    """Repository-relative paths of every generated file. Generated files carry nothing that
    marks them; this list, written by the generators, is what tells them from hand-written ones."""
    if not MANIFEST.exists():
        return set()
    return {line.strip() for line in MANIFEST.read_text().splitlines() if line.strip()}


def is_generated(path: pathlib.Path) -> bool:
    try:
        return str(pathlib.Path(path).resolve().relative_to(REPO)) in manifest()
    except ValueError:
        return False


def owned_by(root: pathlib.Path, entry: str, models: bool) -> bool:
    """Whether a manifest entry under `root` is this script's (`<module>/Models/…`) or the request
    generator's (`<module>/Requests/…` and `<module>/Clients/…`)."""
    path, root = REPO / entry, pathlib.Path(root).resolve()
    return path.is_relative_to(root) and (path.relative_to(root).parts[1] == "Models") == models


def generated_files(root: pathlib.Path, models: bool) -> list[pathlib.Path]:
    return [REPO / m for m in sorted(manifest()) if owned_by(root, m, models) and (REPO / m).exists()]


def record_generated(root: pathlib.Path, names, models: bool) -> None:
    """Replaces the manifest's entries under `root` with `names` (relative to it)."""
    root = pathlib.Path(root).resolve()
    kept = {m for m in manifest() if not owned_by(root, m, models)}
    kept |= {str((root / n).relative_to(REPO)) for n in names}
    MANIFEST.write_text("\n".join(sorted(kept)) + "\n")


def shortest_unique(dotted: dict[str, str], taken: set[str]) -> dict[str, str]:
    """key -> file stem: the leaf of a dotted type path, lengthened by parent components while
    it clashes with another key or a name already taken. SwiftPM requires unique basenames
    across a target, folders notwithstanding; they are kept unique across the whole package, so
    a file keeps its name if its module changes."""
    import collections
    parts = {k: v.split(".") for k, v in dotted.items()}
    depth = {k: 1 for k in dotted}
    while True:
        stems = {k: ".".join(parts[k][-depth[k]:]) for k in dotted}
        count = collections.Counter(stems.values())
        grew = False
        for k, s in stems.items():
            if (count[s] > 1 or s in taken) and depth[k] < len(parts[k]):
                depth[k] += 1
                grew = True
        if not grew:
            return stems


def layout(source_root: str = "Sources") -> dict[str, tuple[str, str]]:
    """resource -> (folder, stem) of its generated model file. Requests (`stem+Requests.swift`)
    share the stem. Hand-written files count as taken names, so a generated file lengthens rather
    than collide with one."""
    dotted = {n: p.lstrip("/") for n, p in RESOURCES.items()}
    dotted.update(UNION_RESOURCES)
    taken: set[str] = set()
    root = pathlib.Path(source_root)
    if root.exists():
        for p in root.rglob("*.swift"):
            if "+" not in p.name and not is_generated(p):
                taken.add(p.name[:-len(".swift")])
    stems = shortest_unique(dotted, taken)
    return {n: ("/".join(dotted[n].split(".")[:-1]), stems[n]) for n in dotted}


def live_resource(name: str) -> str:
    """`deleted_customer` is a customer as far as types go."""
    return name[len("deleted_"):] if name.startswith("deleted_") and name not in UNION_RESOURCES else name


def place(resource: str, where: tuple[str, str], kind: str, suffix: str = "") -> str:
    """The path of one of a resource's files, relative to `Sources`: its module, what it is
    (`Models`, `Requests`), then its namespace, less the part the module already stands for."""
    folder, stem = where
    module = module_for(resource)
    first, *rest = folder.split("/")
    if f"Stripe{first}" == module:
        folder = "/".join(rest)
    return f"{module}/{kind}/{model_file(folder, stem, suffix)}"


def swift_format(paths: list[pathlib.Path]) -> None:
    """Formats freshly written files with the repository's `.swift-format`, so what the
    generator writes is what `swift format lint --strict` accepts and what `--check` compares."""
    import shutil
    import subprocess
    if not paths:
        return
    if shutil.which("swift") is None:
        raise SystemExit("swift is required on PATH to format generated sources")
    # The configuration is named explicitly: swift-format otherwise searches upward from each
    # file, and the files `--check` renders live in a temporary directory.
    configuration = pathlib.Path(__file__).resolve().parent.parent / ".swift-format"
    subprocess.run(
        ["swift", "format", "format", "--in-place", "--parallel", "--configuration", str(configuration), *map(str, paths)],
        check=True,
    )


def formatted(files: dict[str, str]) -> dict[str, str]:
    """The files as swift-format would leave them, without touching the tree."""
    import tempfile
    with tempfile.TemporaryDirectory() as tmp:
        root = pathlib.Path(tmp)
        for name, body in files.items():
            (root / name).parent.mkdir(parents=True, exist_ok=True)
            (root / name).write_text(body)
        swift_format([root / name for name in files])
        return {name: (root / name).read_text() for name in files}


def model_file(folder: str, stem: str, suffix: str = "") -> str:
    return f"{folder}/{stem}{suffix}.swift" if folder else f"{stem}{suffix}.swift"


LICENSE_HEADER = """//===----------------------------------------------------------------------===//
//
// This source file is part of the swift-stripe open source project
//
// Copyright (c) 2026 the swift-stripe project authors
// Licensed under Apache License v2.0
//
// See LICENSE for license information
// See NOTICE for attribution of derived work
//
// SPDX-License-Identifier: Apache-2.0
//
//===----------------------------------------------------------------------===//
"""

HEADER = LICENSE_HEADER + """
{imports}#if canImport(FoundationEssentials)
import FoundationEssentials
#else
import Foundation
#endif

"""


def import_block(imports: str) -> str:
    return imports + "\n" if imports else ""


class Enum:
    def __init__(self, name: str, values: list[str], description: str | None):
        self.name, self.values, self.description = name, values, description
        self.open = False       # decodes a value the spec does not list

    def render(self, indent: str) -> str:
        out = ""
        if self.open:
            # `incorrectPostalCode` in `Code` is Stripe's name for it, not a repetition of the type's
            out += f"{indent}// swift-format-ignore: DontRepeatTypeInStaticProperties\n"
        if self.description:
            out += f"{indent}/// {self.description}\n"
        if self.open:
            out += f"{indent}///\n{indent}/// Stripe adds values over time; one not listed here still decodes, as its ``rawValue``.\n"
            out += f"{indent}public struct {ident(self.name)}: RawRepresentable, Codable, Hashable, Sendable {{\n"
            out += f"{indent}    public let rawValue: String\n\n"
            out += f"{indent}    public init(rawValue: String) {{ self.rawValue = rawValue }}\n\n"
            for v in self.values:
                out += f'{indent}    public static let {enum_case(v)} = Self(rawValue: "{v}")\n'
            return out + f"{indent}}}\n"
        out += f"{indent}public enum {ident(self.name)}: String, Codable, Hashable, Sendable {{\n"
        for v in self.values:
            c = enum_case(v)
            raw = f' = "{v}"' if c.strip("`") != v else ""
            out += f"{indent}    case {c}{raw}\n"
        out += f"{indent}}}\n"
        return out


class Field:
    def __init__(self, name, wire, swift_type, description, wrapper=None,
                 id_wrapper=False, collection_wrapper=False, boxed=False):
        self.name, self.wire, self.swift_type, self.description = name, wire, swift_type, description
        self.wrapper, self.id_wrapper, self.collection_wrapper = wrapper, id_wrapper, collection_wrapper
        self.boxed = boxed


class Union:
    def __init__(self, name: str, cases: list, keywords: list[str], free: bool):
        self.name, self.cases, self.keywords, self.free = name, cases, keywords, free


class Struct:
    def __init__(self, name: str, path: str, description: str | None):
        self.name, self.path, self.description = name, path, description
        self.fields: list[Field] = []
        self.enums: list[Enum] = []
        self.nested: list[Struct] = []
        self.has_id = False
        self.id_optional = False
        self.has_object = False
        self.is_reference = False       # an expandable object that is not a resource
        self.union: Union | None = None

    @staticmethod
    def wrapper_type(f: "Field") -> str:
        if f.boxed:
            return f"Boxed<{f.swift_type}?>"
        return f.wrapper.lstrip("@")

    def render(self, indent: str) -> str:
        i = indent
        conformances = "Codable, Hashable, Sendable" + (", Identifiable" if self.has_id and not self.id_optional else "") + \
            (", Stripe.ResourceReference" if self.is_reference else "")
        out = ""
        if self.description:
            out += f"{i}/// {self.description}\n"
        out += f"{i}public struct {ident(self.name)}: {conformances} {{\n"
        if self.is_reference:
            out += f"{i}    public typealias Model = Self\n"
        if self.has_id:
            decl = "public var id: ID?" if self.id_optional else "public let id: ID"
            out += f"{i}    public typealias ID = String\n{i}    {decl}\n"
        if self.has_object:
            out += f"{i}    /// String representing the object's type.\n{i}    public let object: String\n"
        for f in self.fields:
            if f.description:
                out += f"{i}    /// {f.description}\n"
            if f.wrapper:
                out += f"{i}    {f.wrapper} public var {ident(f.name)}: {f.swift_type}?\n"
            else:
                out += f"{i}    public var {ident(f.name)}: {f.swift_type}?\n"
            if self.union and f.wire == "type":
                out += f"{i}    /// The payload `type` selects.\n{i}    public var details: {self.union.name}\n"
        # A spec object with no properties (`konbini: {}`) is a marker; it has nothing to key.
        if not self.fields and not self.has_id and not self.has_object:
            out += f"{i}    public init() {{}}\n{i}}}\n"
            return out
        # CodingKeys, from the same list as the properties
        # a union's `Details` decodes from this container, so the keys are visible to the file
        # Keys are synthesized: the decoder converts snake_case and the form encoder produces it.
        # A union decodes its payloads under keys that are not stored properties, so it spells
        # its keys out, visible to the file for the `Details` enum.
        if self.union:
            out += f"\n{i}    fileprivate enum CodingKeys: String, CodingKey {{\n"
            if self.has_id:
                out += f"{i}        case id\n"
            if self.has_object:
                out += f"{i}        case object\n"
            for f in self.fields:
                out += f"{i}        case {ident(f.name)}\n"
            for f in self.union.cases:
                out += f"{i}        case {ident(f.name)}\n"
            out += f"{i}    }}\n"
        out += "\n"
        # init
        params = ([("id: ID? = nil" if self.id_optional else "id: ID")] if self.has_id else []) + \
                 (["object: String"] if self.has_object else [])
        for f in self.fields:
            params.append(f"{ident(f.name)}: {f.swift_type}? = nil")
            if self.union and f.wire == "type":
                params.append(f"details: {self.union.name}")
        out += f"{i}    public init(\n" + ",\n".join(f"{i}        {p}" for p in params) + f"\n{i}    ) {{\n"
        if self.has_id:
            out += f"{i}        self.id = id\n"
        if self.has_object:
            out += f"{i}        self.object = object\n"
        for f in self.fields:
            n = ident(f.name)
            if f.id_wrapper:
                out += f"{i}        self._{f.name} = Expandable(id: {n})\n"
            elif f.collection_wrapper:
                out += f"{i}        self._{f.name} = ExpandableCollection(ids: {n})\n"
            elif f.boxed:
                out += f"{i}        self._{f.name} = Boxed(wrappedValue: {n})\n"
            else:
                out += f"{i}        self.{n} = {n}\n"
            if self.union and f.wire == "type":
                out += f"{i}        self.details = details\n"
        out += f"{i}    }}\n"
        if self.union:
            out += self.render_union_codable(i + "    ")
        for e in self.enums:
            out += "\n" + e.render(i + "    ")
        for n in self.nested:
            out += "\n" + n.render(i + "    ")
        if self.union:
            out += "\n" + self.render_union_enum(i + "    ")
        out += f"{i}}}\n"
        return out

    def render_union_codable(self, i: str) -> str:
        u = self.union
        out = f"\n{i}public init(from decoder: any Decoder) throws {{\n"
        out += f"{i}    let container = try decoder.container(keyedBy: CodingKeys.self)\n"
        if self.has_id:
            out += f"{i}    self.id = try container.decode{'IfPresent' if self.id_optional else ''}(ID.self, forKey: .id)\n"
        if self.has_object:
            out += f"{i}    self.object = try container.decode(String.self, forKey: .object)\n"
        for f in self.fields:
            n = ident(f.name)
            if f.wrapper:
                out += f"{i}    self._{f.name} = try container.decode({self.wrapper_type(f)}.self, forKey: .{n})\n"
            else:
                out += f"{i}    self.{n} = try container.decodeIfPresent({f.swift_type}.self, forKey: .{n})\n"
        out += f"{i}    self.details = try {u.name}(type: try container.decodeIfPresent(String.self, forKey: .type) ?? \"\", from: container)\n"
        out += f"{i}}}\n\n"
        out += f"{i}public func encode(to encoder: any Encoder) throws {{\n"
        out += f"{i}    var container = encoder.container(keyedBy: CodingKeys.self)\n"
        if self.has_id:
            out += f"{i}    try container.encode{'IfPresent' if self.id_optional else ''}(id, forKey: .id)\n"
        if self.has_object:
            out += f"{i}    try container.encode(object, forKey: .object)\n"
        for f in self.fields:
            n = ident(f.name)
            if f.wrapper:
                out += f"{i}    try container.encode(_{f.name}, forKey: .{n})\n"
            else:
                out += f"{i}    try container.encodeIfPresent({n}, forKey: .{n})\n"
        out += f"{i}    try details.encode(into: &container)\n{i}}}\n"
        return out

    def render_union_enum(self, i: str) -> str:
        u = self.union
        out = f"{i}/// The payload `type` selects; `unknown` carries a type this package does not model.\n"
        out += f"{i}public indirect enum {u.name}: Hashable, Sendable {{\n"

        def payload(f):   # an expandable id keeps its wrapper, so an expanded object is not lost
            return self.wrapper_type(f) if f.id_wrapper else f.swift_type
        for f in u.cases:
            out += f"{i}    case {ident(f.name)}({payload(f)})\n"
        for k in u.keywords:
            out += f"{i}    case {enum_case(k)}\n"
        out += f"{i}    case unknown(type: String)\n\n"
        for f in u.cases:
            n = ident(f.name)
            out += f"{i}    public var {n}: {payload(f)}? {{ if case .{n}(let value) = self {{ return value }}; return nil }}\n"
        out += "\n"
        out += f"{i}    fileprivate init(type: String, from container: KeyedDecodingContainer<CodingKeys>) throws {{\n"
        out += f"{i}        switch type {{\n"
        for f in u.cases:
            n = ident(f.name)
            out += f'{i}        case "{f.wire}":\n'
            if f.id_wrapper:
                out += f"{i}            let value = try container.decode({payload(f)}.self, forKey: .{n})\n"
                out += f"{i}            if value.wrappedValue != nil || value.projectedValue != nil {{ self = .{n}(value) }}"
                out += " else { self = .unknown(type: type) }\n"
            else:
                out += f"{i}            if let value = try container.decodeIfPresent({
                    f.swift_type}.self, forKey: .{n}) {{ self = .{n}(value) }} else {{ self = .unknown(type: type) }}\n"
        for k in u.keywords:
            out += f'{i}        case "{k}": self = .{enum_case(k)}\n'
        out += f"{i}        default: self = .unknown(type: type)\n{i}        }}\n{i}    }}\n\n"
        out += f"{i}    fileprivate func encode(into container: inout KeyedEncodingContainer<CodingKeys>) throws {{\n"
        out += f"{i}        switch self {{\n"
        for f in u.cases:
            n = ident(f.name)
            out += f"{i}        case .{n}(let value): try container.encode(value, forKey: .{n})\n"
        out += f"{i}        default: break\n{i}        }}\n{i}    }}\n{i}}}\n"
        return out


# --------------------------------------------------------------------------------------------

def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("spec")
    ap.add_argument("--out", default="Sources")
    ap.add_argument("--check", action="store_true", help="exit 1 if the files on disk differ from what would be written")
    ap.add_argument("--only", nargs="*", help="emit only these schemas (Shared is always emitted)")
    ap.add_argument("--keep", action="store_true", help="do not delete other generated files under --out")
    args = ap.parse_args()

    gen = Generator(json.load(open(args.spec)), only=set(args.only or []) or None)
    files = gen.run()

    print(f"spec {gen.version}: {len(RESOURCES)} resources, {len(gen.shared_done)} shared types")
    if gen.unions:
        print(f"\n{len(gen.unions)} union(s) emitted as their first member:")
        for u in gen.unions:
            print(f"  {u}")
    if gen.unmapped:
        print(f"\n{len(gen.unmapped)} resource ref(s) with no entry in RESOURCE_TYPES:")
        for r in sorted(gen.unmapped):
            print(f"  {r}")
        return 1
    out = pathlib.Path(args.out)
    if args.check:
        files = formatted(files)
        stale = [n for n, body in files.items() if not (out / n).exists() or (out / n).read_text() != body]
        extra = [p for p in generated_files(out, models=True) if str(p.relative_to(out.resolve())) not in files]
        for n in stale:
            print(f"out of date: {out / n}")
        for p in extra:
            print(f"unexpected: {p}")
        return 1 if stale or extra else 0

    if not args.keep:
        for p in generated_files(out, models=True):
            if str(p.relative_to(out.resolve())) not in files:
                p.unlink()
    for name, content in files.items():
        (out / name).parent.mkdir(parents=True, exist_ok=True)
        (out / name).write_text(content)
    swift_format([out / name for name in files])
    if not args.keep:
        record_generated(out, files, models=True)
    for d in sorted((d for d in out.rglob("*") if d.is_dir()), reverse=True):
        if not any(d.iterdir()):
            d.rmdir()
    print(f"\nwrote {len(files)} files under {out}/")
    return 0


if __name__ == "__main__":
    sys.exit(main())
