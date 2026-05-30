package com.food.controller;

import com.food.model.Restaurant;
import com.food.service.RestaurantService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
public class RestaurantController {

    @Autowired
    private RestaurantService restaurantService;

    // ================= SHOW ALL =================
    @GetMapping("/restaurants")
    public String getAllRestaurants(Model model) {

        List<Restaurant> list = restaurantService.getAllRestaurants();
        model.addAttribute("allRestaurants", list);

        return "restaurant";
    }

    // ================= SHOW ONE =================
    @GetMapping("/restaurant/{id}")
    public String getRestaurant(@PathVariable int id, Model model) {

        Restaurant restaurant = restaurantService.getRestaurantById(id);
        model.addAttribute("restaurant", restaurant);

        return "restaurant-details";
    }

    // ================= ADD =================
    @PostMapping("/restaurant/add")
    public String addRestaurant(@ModelAttribute Restaurant restaurant) {

        restaurantService.saveRestaurant(restaurant);
        return "redirect:/";
    }

    // ================= UPDATE =================
    @PostMapping("/restaurant/update")
    public String updateRestaurant(@ModelAttribute Restaurant restaurant) {

        restaurantService.saveRestaurant(restaurant);
        return "redirect:/";
    }

    // ================= DELETE =================
    @GetMapping("/restaurant/delete/{id}")
    public String deleteRestaurant(@PathVariable int id) {

        restaurantService.deleteRestaurant(id);
        return "redirect:/";
    }
}