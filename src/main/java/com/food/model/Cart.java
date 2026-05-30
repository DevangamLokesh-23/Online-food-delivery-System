package com.food.model;

import java.util.LinkedHashMap;
import java.util.Map;

public class Cart {

    private Map<Integer, CartItem> items = new LinkedHashMap<>();

    // ⭐ NEW FIELD (important)
    private Integer restaurantId;

    public Map<Integer, CartItem> getItems() {
        return items;
    }

    public Integer getRestaurantId() {
        return restaurantId;
    }

    // ADD ITEM
    public boolean addItem(CartItem newItem) {

        int itemKey = newItem.getItemId();

        if (items.isEmpty()) {
            restaurantId = newItem.getRestaurantId();
        }

        if (restaurantId != null &&
            !restaurantId.equals(newItem.getRestaurantId())) {

            return false;
        }

        if (items.containsKey(itemKey)) {

            CartItem existing = items.get(itemKey);

            existing.setQuantity(
                    existing.getQuantity()
                    + newItem.getQuantity()
            );
        }
        else {

            items.put(itemKey, newItem);
        }

        return true;
    }
    public void updateItem(int itemId, int quantity) {
        if (items.containsKey(itemId)) {
            if (quantity <= 0) {
                items.remove(itemId);
            } else {
                items.get(itemId).setQuantity(quantity);
            }
        }
    }

    public void removeItem(int itemId) {
        items.remove(itemId);

        // if cart becomes empty → reset restaurant
        if (items.isEmpty()) {
            restaurantId = null;
        }
    }

    public void clearCart() {
        items.clear();
        restaurantId = null;
    }
 // ⭐ INCREASE QUANTITY
    public void increaseItem(int itemId) {
        if (items.containsKey(itemId)) {
            CartItem item = items.get(itemId);
            item.setQuantity(item.getQuantity() + 1);
        }
    }

    // ⭐ DECREASE QUANTITY
    public void decreaseItem(int itemId) {
        if (items.containsKey(itemId)) {
            CartItem item = items.get(itemId);

            int qty = item.getQuantity() - 1;

            if (qty <= 0) {
                items.remove(itemId);
            } else {
                item.setQuantity(qty);
            }
        }
    }
}