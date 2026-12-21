import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:suchi_shop_ui/components/button.dart';
import 'package:suchi_shop_ui/model/food.dart';
import 'package:suchi_shop_ui/model/shop.dart';
import 'package:suchi_shop_ui/theme/color.dart';

class FoodDetailsPage extends StatefulWidget {
  final Food food;
  const FoodDetailsPage({super.key, required this.food});

  @override
  State<FoodDetailsPage> createState() => _FoodDetailsPageState();
}

class _FoodDetailsPageState extends State<FoodDetailsPage> {

  // quantity
  int quantityCount = 0;

  // decrement form quantity
  void decrementQuantity() {
    setState(() {
      if (quantityCount > 0) {
        quantityCount--;
      }
    });
  }

  // increment form quantity
  void incrementQuantity() {
    setState(() {
      quantityCount++;
    });
  }

  // add to cart
  void addToCart() {
    // only add if there is sth in the cart 
    if (quantityCount > 0) {
      // get access to shop
      final shop = context.read<Shop>();

      // add to cart
      shop.addToCart(widget.food, quantityCount);

      // let the user that it was succesful
      showDialog(
        context: context, 
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          backgroundColor: primaryColor,
          content: Text(
            "Successfully added to cart!",
            style: TextStyle(
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          actions: [
            IconButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              }, 
              icon: Icon(Icons.done, color:  Colors.white,),
            ),
          ],
        ),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.grey.shade900,
      ),
      body: Column(
        children: [
          // listview of food details
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: ListView(
                children: [
                  SizedBox(height: 20,),
                  // image
                  Image.asset(
                    widget.food.imagePath,
                    height: 200,
                  ),
                  SizedBox(height: 25,),
              
                  // rating
                  Row(
                    children: [
                      // star icon
                      Icon(
                        Icons.star,
                        color: Colors.yellow.shade800,
                      ),
                      SizedBox(width: 4,),
              
                      // rating number
                      Text(
                        widget.food.rating,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10,),
              
                  // food name
                  Text(
                    widget.food.name,
                    style: GoogleFonts.dmSerifDisplay(
                      fontSize: 28, 
                      // fontWeight: FontWeight.bold
                    ),
                  ),
                  SizedBox(height: 10,),
              
                  // description
                  Text(
                    "Description",
                    style: TextStyle(
                      color: Colors.grey.shade900,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  SizedBox(height: 10,),

                  Text(
                    "Salmon are ray-finned, mostly migratory fish in the family Salmonidae, best known for their sleek bodies, pink-to-red oily flesh, and epic journeys between freshwater and the ocean. Most species are anadromous-hatching in freshwater rivers, maturing in the sea, and returning to their home streams to spawn (though some populations stay landlocked).",
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      height: 2,
                      fontSize: 15,
                    ),  
                  ),

                ],
              ),
            ),
          ),

          // price + quantity + add to cart button
          Container(
            color: primaryColor,
            padding: EdgeInsets.all(25),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // price + quantity
                    Text(
                      "\$" + widget.food.price,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),



                    // add to cart button
                    Row(
                      children: [
                        // minus button
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: secondaryColor,
                          ),
                          child: IconButton(
                            onPressed: decrementQuantity, 
                            icon: Icon(Icons.remove, color: Colors.white,),),
                        ),

                        // item count text
                        SizedBox(
                          width: 40,
                          child: Center(
                            child: Text(
                              quantityCount.toString(),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        // adding button
                        Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: secondaryColor,
                          ),
                          child: IconButton(
                            onPressed: incrementQuantity, 
                            icon: Icon(Icons.add, color: Colors.white,),),
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 25,),

                // add to cart
                MyButton(
                  text: "Add to Cart", 
                  onTap: addToCart,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}