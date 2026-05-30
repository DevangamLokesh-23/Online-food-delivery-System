package com.food.repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.food.model.User;

public interface UserRepository
        extends JpaRepository<User, Integer> {

    User findByUsername(String username);
}