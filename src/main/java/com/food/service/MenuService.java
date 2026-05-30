package com.food.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.food.model.Menu;
import com.food.repository.MenuRepository;

@Service
public class MenuService {

    @Autowired
    private MenuRepository menuRepository;

    // GET ALL MENUS BY RESTAURANT
    public List<Menu> getAllMenusByRestaurant(
            int restaurantId){

        return menuRepository
                .findByRestaurantId(restaurantId);
    }

    // GET MENU BY ID
    public Menu getMenuById(int menuId){

        return menuRepository
                .findById(menuId)
                .orElse(null);
    }

    // SAVE MENU
    public Menu saveMenu(Menu menu){

        return menuRepository.save(menu);
    }

    // DELETE MENU
    public void deleteMenu(int menuId){

        menuRepository.deleteById(menuId);
    }
}