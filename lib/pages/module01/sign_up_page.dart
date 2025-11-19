import 'package:flutter/material.dart';
import 'package:shopping_store/pages/module01/login_page.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Center(
            child: Column(
              children: [
                SizedBox(height: 60,),
              // Title of sign up page
                Text('Create New Account', style: 
                  TextStyle(fontSize: 30, fontWeight: FontWeight.bold),),
                SizedBox(height: 40,),
          
                Padding(
                // Enter your Name Text Feild
                  padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: 'Enter Your Name', 
                      labelStyle: TextStyle(color: Colors.grey.shade800),
                      //prefixIcon: Icon(Icons.text_fields),
                      // border: OutlineInputBorder(
                      //   borderRadius: BorderRadius.circular(20),
                      //   borderSide: BorderSide(color: Colors.grey.shade800)
                      // ),
                      // focusedBorder: OutlineInputBorder(
                      //   //borderRadius: BorderRadius.circular(20),
                      //  // borderSide: BorderSide(color: Colors.grey.shade800)
                      // ),
                    ),
                  ),
                ),
          
                Padding(
                // Enter Email Text Field 
                  padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 30),
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: 'Email Address', 
                      labelStyle: TextStyle(color: Colors.grey.shade800),
                      //border: OutlineInputBorder(
                        //borderRadius: BorderRadius.circular(20),
                        //borderSide: BorderSide(color: Colors.grey.shade800)
                      //),
                      //focusedBorder: OutlineInputBorder(
                        //borderRadius: BorderRadius.circular(20),
                       // borderSide: BorderSide(color: Colors.grey.shade800)
                      //),
                    ),
                  ),
                ),
                
                 Padding(
                // Enter Password Text Field
                  padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 30),
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: 'Password', 
                      labelStyle: TextStyle(color: Colors.grey.shade800),
                      //border: OutlineInputBorder(
                        //borderRadius: BorderRadius.circular(20),
                        //borderSide: BorderSide(color: Colors.grey.shade800)
                      //),
                      //focusedBorder: OutlineInputBorder(
                        //borderRadius: BorderRadius.circular(20),
                       // borderSide: BorderSide(color: Colors.grey.shade800)
                      //),
                    ),
                  ),
                ),
          
                 Padding(
                // Enter Confirm Text field
                  padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 30),
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: 'Confirm Password', 
                      labelStyle: TextStyle(color: Colors.grey.shade800),
                      //border: OutlineInputBorder(
                        //borderRadius: BorderRadius.circular(20),
                        //borderSide: BorderSide(color: Colors.grey.shade800)
                      //),
                      //focusedBorder: OutlineInputBorder(
                        //borderRadius: BorderRadius.circular(20),
                       // borderSide: BorderSide(color: Colors.grey.shade800)
                      //),
                    ),
                  ),
                ),
              // sign  up button
                SizedBox(height: 20,),
                ElevatedButton(onPressed: (){}, 
                  child: Text('Sign Up', style: TextStyle(color: Colors.white),),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueGrey[600],
                    foregroundColor: Colors.white,
                    elevation: 5,
                    minimumSize: Size(30, 50),
                  ),
                ),
          
                SizedBox(height: 30,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                  InkWell(
                    onTap: () {
                    },
                    child: Icon(Icons.apple_outlined, color: Colors.grey,size: 35,)),
          
                  SizedBox(width: 30,),
                  InkWell(
                    onTap: () {
                    },
                    child: Image.asset('lib/images/google-logo.png',height: 35,width: 35,)),
          
                  SizedBox(width:  30,),
                  InkWell(
                    onTap: () {
                    },
                    child: Icon(Icons.facebook, color: Colors.blue,size: 35,)),
          
                ],), 
          
                // Text already have an account
                SizedBox(height:  20,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Already have an account? '),
                  // tab able login
                  
                    InkWell(
                      onTap: () {
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> LoginPage()),);
                      },
                      
                      child: Text('Login', style: TextStyle(),)),
                  ],
                ),
              ],
            ),
            
          ),
        ),
      ),
    );
  }
}