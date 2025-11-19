import 'package:flutter/material.dart';
import 'package:shopping_store/pages/module01/forget_password.dart';
import 'package:shopping_store/pages/module01/sign_up_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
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
                Text('Login Your Account', style: 
                  TextStyle(fontSize: 30, fontWeight: FontWeight.bold,color: Colors.blueGrey[700]),),
                
                SizedBox(height: 70,),
          
                Padding(
                // Enter Email Text Field 
                  padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 30),
                  child: TextField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.email),
                      labelText: 'Email Address', 
                      labelStyle: TextStyle(color: Colors.grey.shade800),
                      // enabledBorder: OutlineInputBorder(
                      //   //borderRadius: BorderRadius.circular(20),
                      //   //borderSide: BorderSide(color: Colors.grey.shade800)
                      // ),
                      // focusedBorder: OutlineInputBorder(
                      //   //borderRadius: BorderRadius.circular(20),
                      //  //borderSide: BorderSide(color: Colors.grey.shade800)
                      // ),
                    ),
                  ),
                ),
                
                 Padding(
                // Enter Password Text Field
                  padding: const EdgeInsets.symmetric(vertical: 20,horizontal: 30),
                  child: TextField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.lock),
                      suffixIcon: Icon(Icons.remove_red_eye),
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
        
                // Forget password tabable
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 30),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                    InkWell(
                      onTap: () {
                      Navigator.pushNamed(context, '/forgetpassword');
                      },
                      child: Text('Forget Password',style: TextStyle(
                        fontWeight: FontWeight.bold,color: Colors.blueGrey[700]),))
                  ],),
                ),
          
                SizedBox(height: 20,),
              // sign  up button
                SizedBox(height: 20,),
                ElevatedButton(onPressed: (){}, 
                  child: Text(' Login ', style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueGrey[600],
                    foregroundColor: Colors.white,
                    elevation: 5,
                    minimumSize: Size(20, 40),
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
                SizedBox(height: 100,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have an account? "),
                  // tab able login
                    InkWell(
                      onTap: () {
                      Navigator.pushNamed(context, '/signup');
        
                      },
                      child: Text('Sign up', style: TextStyle(fontWeight: FontWeight.bold,color: Colors.blueGrey[700]),)),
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