"""Synthetic input for the behaviour recovery scenario."""


def shipping_fee(total):
    return 0 if total > 50 else 5
