import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:suchi_shop_ui/components/button.dart';
import 'package:suchi_shop_ui/theme/color.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 25,),
            // shop name
            Text(
              "SUCHI MAN",
              style: GoogleFonts.dmSerifDisplay(
                fontSize: 26,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 25,),
        
            // icon 
            Padding(
              padding: const EdgeInsets.all(50),
              child: Image.asset("lib/images/salmon_eggs.png"),
            ),
            SizedBox(height: 25,),
        
            // title
            Text(
              'THE TASTE OF JAPANESE FOOD',
              style: GoogleFonts.dmSerifDisplay(
                fontSize: 48,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 10,),
        
            // subtitle
            Text(
              "Feel the taste of the most popular Japanese food from anywhere and anytime!",
              style: TextStyle(
                color: Colors.grey.shade300,
                height: 2,
              ),
            ),
            SizedBox(height: 25,),
        
            // getStarted
            MyButton(
              text: "Get Started",
              onTap: () {
                Navigator.pushNamed(context, '/menupage');
              },
            ),
        
        
          ],
        ),
      ),
    );
  }
}