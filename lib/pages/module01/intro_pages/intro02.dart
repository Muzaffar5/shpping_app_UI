import 'package:flutter/material.dart';

class Intro02 extends StatelessWidget {
  const Intro02({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      
      body: Stack(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                
                children: [
                  SizedBox(height: 50,),
                  Text('Dicover Somthing New', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),),
                  Text('The new  arrivals for you', style: TextStyle(fontSize: 15),),
                ],
              ),
            ],
          ),
          // backround container
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                height: 350,
                width: double.infinity,
                color: Colors.blueGrey[600],
                child: Text(''),
              ),
            ],
          ),
      
          // front Picture
          Row(
            //crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 150, horizontal: 100),
                child: Container(
                  height: 380,
                  width: 300,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(30),
                    image: DecorationImage(image: 
                      AssetImage('lib/images/intro02.jpg'),fit: BoxFit.cover)
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}