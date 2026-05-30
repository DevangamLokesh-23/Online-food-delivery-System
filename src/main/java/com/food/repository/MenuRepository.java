package com.food.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.food.model.Menu;

@Repository
public interface MenuRepository
        extends JpaRepository<Menu, Integer> {

    List<Menu> findByRestaurantId(int restaurantId);

}