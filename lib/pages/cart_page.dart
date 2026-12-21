import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:suchi_shop_ui/components/button.dart';
import 'package:suchi_shop_ui/model/food.dart';
import 'package:suchi_shop_ui/model/shop.dart';
import 'package:suchi_shop_ui/theme/color.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});


  // remove from cart
  void removeFromCart(Food food, BuildContext context) {
    // get access to shop
    final shop = context.read<Shop>();

    // removing from cart
    shop.removeFromCart(food);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<Shop>(
      builder: (context, value, child) => Scaffold(
        backgroundColor: primaryColor,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: Colors.grey.shade900,
          title: Center(
            child: Text("My Cart"),
          ),
        ),

        body: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: value.cart.length,
                itemBuilder: (context, index) {
                  // get food from cart
                  final Food food = value.cart[index];
              
                  // get food name
                  final String foodName = food.name;
              
                  // get food price
                  final String foodPrice = food.price;
              
                  // return list tile
                  return Container(
                    decoration: BoxDecoration(
                      color: secondaryColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    margin: EdgeInsets.only(left: 25, right: 25, top: 25),
                    child: ListTile(
                      title: Text(
                        foodName,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white
                        ),
                      ),
                      subtitle: Text(
                        "\$"+foodPrice,
                        style: TextStyle(
                          color: Colors.grey.shade200,
                        ),
                      ),
                      trailing: IconButton(
                        onPressed: () => removeFromCart(food, context), 
                        icon: Icon(
                          Icons.delete,
                          color: Colors.grey.shade300,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),


             Padding(
              padding: const EdgeInsets.all(25.0),
              child: MyButton(
                text: "Pay Now", 
                onTap: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}