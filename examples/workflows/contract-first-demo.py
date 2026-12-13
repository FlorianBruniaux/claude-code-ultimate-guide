#!/usr/bin/env python3
"""Local teaching model, not an OpenAPI compiler or a provider integration test."""
import asyncio
import copy
import unittest

CONTRACT = {
    "properties": {"id": "string", "note": "string"},
    "required": ["id"],
}


def render_type(contract):
    """Generate a flat TypeScript type from this example's restricted contract."""
    properties = contract["properties"]
    required = set(contract["required"])
    if not required <= properties.keys():
        raise ValueError("required field has no property definition")
    if any(not name.isascii() or not name.isidentifier() for name in properties):
        raise ValueError("unsupported field name")
    if any(kind != "string" for kind in properties.values()):
        raise ValueError("this teaching generator only supports strings")
    fields = [f"  {name}{'' if name in required else '?'}: string;"
              for name in sorted(properties)]
    return "export type Item = {\n" + "\n".join(fields) + "\n};\n"


def validate_fixture(contract, payload):
    render_type(contract)  # Reject unsupported contracts instead of guessing.
    if not isinstance(payload, dict):
        raise ValueError("expected an object")
    if not set(contract["required"]) <= payload.keys():
        raise ValueError("required field is missing")
    if not payload.keys() <= contract["properties"].keys():
        raise ValueError("undeclared field")
    if any(not isinstance(value, str) for value in payload.values()):
        raise ValueError("expected string values")


async def simulated_response(contract, scenario="success", environment="test"):
    if environment != "test":
        raise ValueError("simulation is only enabled in the test environment")
    if scenario == "unavailable":
        return 503, {"error": "unavailable"}
    if scenario not in {"success", "slow"}:
        raise ValueError("unknown scenario")
    if scenario == "slow":
        await asyncio.sleep(0.01)
    payload = {"id": "fixture-1"}
    validate_fixture(contract, payload)
    return 200, payload


class ContractChecks(unittest.IsolatedAsyncioTestCase):
    def test_generation_is_repeatable_and_marks_optional_fields(self):
        output = render_type(CONTRACT)
        self.assertEqual(output, render_type(copy.deepcopy(CONTRACT)))
        self.assertEqual(output, "export type Item = {\n  id: string;\n  note?: string;\n};\n")

    def test_contract_change_invalidates_old_fixture(self):
        changed = copy.deepcopy(CONTRACT)
        changed["required"].append("note")
        self.assertNotEqual(render_type(CONTRACT), render_type(changed))
        with self.assertRaises(ValueError):
            validate_fixture(changed, {"id": "fixture-1"})

    def test_rejects_bad_values_and_unknown_fields(self):
        for payload in ({}, {"id": 1}, {"id": "x", "other": "y"}, []):
            with self.subTest(payload=payload), self.assertRaises(ValueError):
                validate_fixture(CONTRACT, payload)

    def test_rejects_unsupported_contract(self):
        for contract in ({"properties": {"id": "integer"}, "required": ["id"]},
                         {"properties": {}, "required": ["id"]}):
            with self.assertRaises(ValueError):
                render_type(contract)

    async def test_success_and_slow_paths(self):
        for scenario in ("success", "slow"):
            self.assertEqual(await simulated_response(CONTRACT, scenario),
                             (200, {"id": "fixture-1"}))

    async def test_error_path(self):
        self.assertEqual(await simulated_response(CONTRACT, "unavailable"),
                         (503, {"error": "unavailable"}))

    async def test_unknown_scenario_fails(self):
        with self.assertRaises(ValueError):
            await simulated_response(CONTRACT, "unknown")

    async def test_simulation_refuses_non_test_environments(self):
        for environment in ("production", "staging", ""):
            with self.assertRaises(ValueError):
                await simulated_response(CONTRACT, environment=environment)


if __name__ == "__main__":
    unittest.main(verbosity=2)
