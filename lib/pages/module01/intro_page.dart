import 'package:flutter/material.dart';
import 'package:shopping_store/pages/module01/intro_pages/intro01.dart';
import 'package:shopping_store/pages/module01/intro_pages/intro02.dart';
import 'package:shopping_store/pages/module01/intro_pages/intro03.dart';
import 'package:shopping_store/pages/module01/login_page.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();

}

class _IntroPageState extends State<IntroPage> {
  PageController _controller = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // intro pages
          PageView(
            controller: _controller,
            children: [
            Intro01(),
            Intro02(),
            intro03(),
          ],),
          Container(
          // intro pages  inv    dicators
            alignment: Alignment(0, 0.60),
            child: SmoothPageIndicator(
              controller: _controller,
              count: 3,
              // page indicator customization
              effect: CustomizableEffect(
                activeDotDecoration: DotDecoration(
                  width: 5,
                  height: 5,
                  color: Colors.white, // active dot fill
                  borderRadius: BorderRadius.circular(8),
                  dotBorder: DotBorder(color: Colors.white), // active border
                ),
                // indicator dot decoration
                dotDecoration: DotDecoration(
                  width: 5,
                  height: 5,
                  color: Colors.transparent, // inactive dot empty
                  borderRadius: BorderRadius.circular(8),
                  dotBorder: DotBorder(color: Colors.white), // outline only
                ),
                spacing: 8.0,
              ),
            )
          ),

          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 70),
                child: Column(
                // shopping now button
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    ElevatedButton(onPressed: (){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> LoginPage()),);
                    },
                     child: Text('Shopping Now',style: TextStyle(color: Colors.white),),
                     style: ElevatedButton.styleFrom(
                      elevation: 2,
                      minimumSize: Size(30, 50),
                      // ignore: deprecated_member_use
                      backgroundColor: Colors.blueGrey.shade200.withOpacity(0.4),
                      foregroundColor: Colors.white,
                      // side: BorderSide(color: Colors.white)
                     ),),
                  ],
                ),
              ),
            ],
          ),
      ],),
    );
  }
}