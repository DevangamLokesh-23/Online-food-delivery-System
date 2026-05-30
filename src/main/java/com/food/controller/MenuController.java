package com.food.controller;

import java.util.List;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.food.model.Menu;
import com.food.model.Restaurant;
import com.food.service.MenuService;
import com.food.service.RestaurantService;

@Controller
public class MenuController {

    @Autowired
    private MenuService menuService;     

    @Autowired       
    private RestaurantService restaurantService;

    @GetMapping("/menu")       
    public String showMenu(
            @RequestParam("restaurantId")
            int restaurantId,        

            HttpSession session,    

            Model model){

        // LOGIN CHECK
        if(session.getAttribute("loggedUser") == null){

            return "redirect:/login";
        }

        List<Menu> allMenusByRestaurant =
                menuService
                .getAllMenusByRestaurant(
                        restaurantId);

        Restaurant restaurant =
                restaurantService.getRestaurantById(restaurantId);

        model.addAttribute("restaurant", restaurant);

        model.addAttribute(
                "allMenusByRestaurant",
                allMenusByRestaurant);

        return "menu";
    }
}