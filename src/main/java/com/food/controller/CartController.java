package com.food.controller;

import com.food.model.Cart;
import com.food.model.CartItem;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

@Controller
public class CartController {

    private Cart getCart(HttpSession session) {
        Cart cart = (Cart) session.getAttribute("cart");

        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
        }

        return cart;
    }

    // ADD TO CART
    @PostMapping("/addToCart")
    public String addToCart(@RequestParam int menuId,
                            @RequestParam String itemName,
                            @RequestParam double price,
                            @RequestParam int quantity,
                            @RequestParam int restaurantId,
                            @RequestParam String imagePath,
                            @RequestParam(defaultValue = "false")
                            boolean replaceCart,
                            HttpSession session) {

        Cart cart = getCart(session);

        CartItem item = new CartItem();

        item.setItemId(menuId);
        item.setItemName(itemName);
        item.setPrice(price);
        item.setQuantity(quantity);
        item.setRestaurantId(restaurantId);
        item.setImagePath(imagePath);

        // User confirmed replace
        if(replaceCart){
            cart.clearCart();
        }

        boolean added = cart.addItem(item);

        // Different restaurant detected
        if(!added){

            return "redirect:/menu?restaurantId="
                    + restaurantId
                    + "&showPopup=true"
                    + "&menuId=" + menuId
                    + "&itemName=" + itemName
                    + "&price=" + price
                    + "&quantity=" + quantity
                    + "&imagePath=" + imagePath;
        }

        session.setAttribute("cart", cart);

        return "redirect:/cart";
    }
    // VIEW CART (ONLY ONE MAPPING)
    @GetMapping("/cart")
    public String viewCart() {
        return "cart";
    }

    // ACTION HANDLER (INCREASE / DECREASE / REMOVE)
    @GetMapping("/cartAction")
    public String cartAction(@RequestParam String action,
                             @RequestParam int itemId,
                             HttpSession session) {

        Cart cart = getCart(session);

        CartItem item = cart.getItems().get(itemId);

        if (item != null) {

            if ("increase".equals(action)) {
                item.setQuantity(item.getQuantity() + 1);
            }

            else if ("decrease".equals(action)) {
                int qty = item.getQuantity() - 1;

                if (qty <= 0) {
                    cart.removeItem(itemId);
                } else {
                    item.setQuantity(qty);
                }
            }

            else if ("remove".equals(action)) {
                cart.removeItem(itemId);
            }
        }

        session.setAttribute("cart", cart);
        return "redirect:/cart";
    }

    // REMOVE (optional direct remove)
    @GetMapping("/removeItem")
    public String removeItem(@RequestParam int itemId, HttpSession session) {

        Cart cart = getCart(session);
        cart.removeItem(itemId);

        session.setAttribute("cart", cart);

        return "redirect:/cart";
    }

    // CLEAR CART
    @GetMapping("/clearCart")
    public String clearCart(HttpSession session) {

        session.setAttribute("cart", new Cart());

        return "redirect:/cart";
    }
}