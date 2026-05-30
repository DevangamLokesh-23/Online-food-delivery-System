package com.food.controller;

import com.food.model.User;
import com.food.service.UserService;

import jakarta.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class UserController {

    @Autowired
    private UserService userService;

    // ================= LOGIN PAGE =================

    @GetMapping("/login")
    public String loginPage() {

        return "login";
    }

    // ================= REGISTER PAGE =================

    @GetMapping("/register")
    public String registerPage() {

        return "register";
    }

    // ================= REGISTER =================
       
    @PostMapping("/register")
    public String registerUser(@ModelAttribute User user) {

        userService.saveUser(user);

        return "login";
    }
       
    // ================= LOGIN =================

    @PostMapping("/login")
    public String loginUser(@RequestParam String username,
                            @RequestParam String password,
                            HttpSession session,
                            Model model) {

        User user = userService.loginUser(username, password);

        if(user != null) {

            session.setAttribute("loggedUser", user);

            return "redirect:/restaurants";
        }

        model.addAttribute("error",
                "Invalid Username or Password");      

        return "login";
    }
}