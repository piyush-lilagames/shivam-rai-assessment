"""
Inventory Item Stacking
========================
Implement the function below. Do not rename it or change its signature.

Use only the Python standard library.
"""


def add_item(
    inventory: list[dict | None],
    new_item: dict,
) -> tuple[list[dict | None], int]:
    """
    Attempt to add an item to the inventory.

    Args:
        inventory: List of inventory slots (None = empty, dict = item stack).
        new_item: Item to add with keys: item_id, quantity, max_stack, stackable.

    Returns:
        Tuple of (updated inventory, leftover quantity that didn't fit).

    Rules:
        1. If stackable, first fill existing stacks of same item_id (left-to-right).
        2. Then fill empty slots with new stacks (left-to-right), up to max_stack each.
        3. If NOT stackable, each unit takes its own slot (quantity=1 per slot).
        4. Return leftover quantity.
        5. Do NOT reorder existing items.
    """
    raise NotImplementedError


if __name__ == "__main__":
    # Quick smoke test
    inv = [
        {"item_id": "potion", "quantity": 7, "max_stack": 10, "stackable": True},
        None,
        None,
    ]
    result_inv, leftover = add_item(
        inv, {"item_id": "potion", "quantity": 5, "max_stack": 10, "stackable": True}
    )
    print(f"Inventory: {result_inv}")
    print(f"Leftover: {leftover}")
