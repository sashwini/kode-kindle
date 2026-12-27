import unittest
from importlib import import_module

from fixtures.shipping import shipping_fee


class ScaffoldTests(unittest.TestCase):
    def test_packages_import(self):
        for name in ("analysis", "generation", "validation", "storage", "agent", "review"):
            with self.subTest(package=name):
                import_module(f"kode_kindle.{name}")

    def test_fee_at_threshold(self):
        self.assertEqual(shipping_fee(50), 5)

    def test_free_shipping_above_threshold(self):
        self.assertEqual(shipping_fee(51), 0)
