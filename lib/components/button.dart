import 'package:flutter/material.dart';
import 'package:suchi_shop_ui/theme/color.dart';

class MyButton extends StatelessWidget {
  final String text;
  final void Function()? onTap;

  const MyButton({
    super.key, 
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: secondaryColor,
          borderRadius: BorderRadius.circular(12)
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: TextStyle(
                fontSize: 20,
                color: Colors.white
              ),
            ),
            const SizedBox(width: 5,),
      
            Icon(Icons.arrow_forward, color: Colors.white,)
          ],
        ),
      ),
    );
  }
}