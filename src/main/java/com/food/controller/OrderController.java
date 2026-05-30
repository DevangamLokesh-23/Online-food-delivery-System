package com.food.controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class OrderController {

    @PostMapping("/placeOrder")
    public String placeOrder(@RequestParam("name") String name,
                             @RequestParam("phone") String phone,
                             @RequestParam("address") String address,
                             @RequestParam(value = "landmark", required = false) String landmark,
                             @RequestParam("paymentMode") String paymentMode,
                             HttpSession session) {

        // TODO: Save order in database later

        session.removeAttribute("cart");

        return "redirect:/success";
    }

    @GetMapping("/success")
    public String successPage() {
        return "success";
    }
}