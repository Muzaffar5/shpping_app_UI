import 'package:flutter/material.dart';
import 'package:shopping_store/pages/module01/intro_page.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
     return Scaffold(
      body: Stack(
        children:[ Container(
          
          height: double.infinity,
          width: double.infinity,
        // 🖼️ Background image
        
          decoration: BoxDecoration(
            //color: Colors.amberAccent,
            image: DecorationImage(
              image: AssetImage('lib/images/tps_copy.jpg',),
              fit: BoxFit.cover, 
               // makes it fill the screen
            ),
          ),
        ),
      // image Dullness
        Container(
          height: double.infinity,
          width: double.infinity,
          // ignore: deprecated_member_use
          color: Colors.black.withOpacity(0.6),
        ),
        
          Padding(
            // Texts
            padding: const EdgeInsets.symmetric(vertical: 100),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
            //  crossAxisAlignment: CrossAxisAlignment.start,
              children: [
            
                Text('Welcome to MyStore!',style: 
                  TextStyle(color: Colors.white,fontSize: 20),),
            
                Text('The house of Fashinista.',style: 
                  TextStyle(color: Colors.white,fontSize: 12),),
               // button for get started
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 130, vertical: 50),
                  child: ElevatedButton( 
                    onPressed: (){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => IntroPage() ), );
                    },
                      
                    style: ElevatedButton.styleFrom(
                      // ignore: deprecated_member_use
                      backgroundColor: Colors.blueGrey.withOpacity(0.8),
                      foregroundColor: Colors.white,
                      minimumSize: Size(double.infinity, 60),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(30),
                        // side: BorderSide(
                        //   color: Colors.white,
                        //   width: 1),
                      ),
                      elevation: 10,
                    ), 
                    
                    child: Text('Get Started', style: 
                      TextStyle(color: Colors.white,
                      //fontWeight: FontWeight.bold,
                      fontSize: 18
                    ),)    
                  ),
                ),
              ],
            ),
          ),
      ]),
    );
  }
}