import 'package:flutter/material.dart';
import 'package:suchi_shop_ui/model/food.dart';

class Shop extends ChangeNotifier{
  
  // food menu
  final List<Food> _foodMenu = [
    // salmon suchi
    Food(
      name: "Salmon Suchi", 
      price: "21.00", 
      imagePath: "lib/images/salmon_sushi.png",
      rating: "4.8",
    ),

    // tuna
    Food(
      name: "Tuna", 
      price: "23.40", 
      imagePath: "lib/images/tuna.png",
      rating: "4.2",
    ),

    // big tuna
    Food(
      name: "Big Tuna", 
      price: "35.80", 
      imagePath: "lib/images/big_tuna.png",
      rating: "4.5",
    ),

    // tuna and suchi
    Food(
      name: "Tuna and Suchi", 
      price: "42.60", 
      imagePath: "lib/images/sushi_with_tuna.png",
      rating: "4.9",
    ),

    // salmon eggs
    Food(
      name: "Salmon Eggs", 
      price: "62.10", 
      imagePath: "lib/images/salmon_eggs.png",
      rating: "5.0",
    ),




  ];

  // customer cart
  List<Food> _cart = [];

  // getter methodes
  List<Food> get foodMenu => _foodMenu;
  List<Food> get cart => _cart;

  // add to cart
  void addToCart (Food foodItem, int quantity) {
    for (int i = 0; i < quantity; i++) {
      _cart.add(foodItem);
      notifyListeners();
    }
  }

  // remove from cart
  void removeFromCart(Food food) {
    _cart.remove(food);
    notifyListeners();
  }
}