package com.food.service;

import com.food.model.User;
import com.food.repository.UserRepository;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

@Service
public class UserService {

    @Autowired
    private UserRepository userRepository;

    // ================= REGISTER =================

    public void saveUser(User user) {

        userRepository.save(user);
    }

    // ================= LOGIN =================

    public User loginUser(String username,
                          String password) {

        User user =
        userRepository.findByUsername(username);

        if(user != null &&
           user.getPassword().equals(password)) {

            return user;
        }

        return null;
    }
}