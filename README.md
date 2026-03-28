# Game Backend Assessment — Junior Level

## Problem B: Inventory Item Stacking

**Difficulty:** Junior | **Topics:** Arrays, Logic, Edge Cases

### The Scenario

In an RPG game, players have a fixed-size inventory grid. When a player picks up an item, the game must:

1. Try to add it to an existing stack of the same item (if the stack isn't full).
2. If no existing stack has room, place the item in the first empty slot.
3. If the pickup quantity is larger than what fits in one stack, split it across multiple stacks/slots.

### Your Task

Implement the function `add_item(inventory, new_item)`:

```python
def add_item(
    inventory: list[dict | None],
    new_item: dict
) -> tuple[list[dict | None], int]:
    """
    Attempt to add an item to the inventory.

    Args:
        inventory: A list of inventory slots. Each slot is either:
            - None (empty slot)
            - A dict: {"item_id": str, "quantity": int, "max_stack": int, "stackable": bool}

        new_item: The item to add:
            {"item_id": str, "quantity": int, "max_stack": int, "stackable": bool}

    Returns:
        A tuple of:
            - The updated inventory (same list, modified in place AND returned)
            - The quantity of items that could NOT be added (overflow / leftover)

    Rules:
        1. If the item is stackable, first try to fill existing stacks of the
           same item_id (iterate left-to-right) up to their max_stack.
        2. Then place remaining quantity into empty (None) slots as new stacks
           (left-to-right), each up to max_stack.
        3. If the item is NOT stackable, each unit goes into its own slot
           (quantity is always set to 1 per slot).
        4. Return any quantity that could not fit as the leftover.
        5. Do NOT reorder existing items.
    """
    ...
```

### Item Schema

```python
{
    "item_id": "health_potion",  # Unique item identifier
    "quantity": 5,               # How many in this stack
    "max_stack": 10,             # Maximum per stack
    "stackable": True            # Whether this item can stack
}
```

### Examples

```python
# Example 1: Add to existing stack
inventory = [
    {"item_id": "potion", "quantity": 7, "max_stack": 10, "stackable": True},
    None,
    None,
]
add_item(inventory, {"item_id": "potion", "quantity": 5, "max_stack": 10, "stackable": True})
# Result: inventory[0] has quantity=10, inventory[1] has potion quantity=2
# Leftover: 0

# Example 2: Non-stackable item
inventory = [None, None, None]
add_item(inventory, {"item_id": "sword", "quantity": 2, "max_stack": 1, "stackable": False})
# Result: inventory[0] = sword(qty=1), inventory[1] = sword(qty=1)
# Leftover: 0

# Example 3: Inventory full
inventory = [
    {"item_id": "potion", "quantity": 10, "max_stack": 10, "stackable": True},
]
add_item(inventory, {"item_id": "potion", "quantity": 3, "max_stack": 10, "stackable": True})
# Result: unchanged
# Leftover: 3
```

### Constraints

- `1 <= len(inventory) <= 100` (inventory size)
- `1 <= new_item["quantity"] <= 1000`
- `1 <= max_stack <= 100`
- `item_id` is a non-empty string
- The inventory is modified **in place** and also returned

### What We Evaluate

- Correct handling of all edge cases (full inventory, non-stackable, split across stacks)
- Clean, readable logic
- No unnecessary data structure overhead

---

## How to Submit

1. **Fork** this repository
2. Implement your solution in `solution.py` — do not rename the function or file
3. Open a **Pull Request** back to `main`
4. GitHub Actions will run automatically — green check = all tests pass
5. Use only the Python standard library (no external packages)
