
import 'package:flutter/material.dart';
import 'package:shopping_store/pages/module01/colors.dart';
import 'package:shopping_store/pages/module01/login_page.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.of(context).pop(MaterialPageRoute(builder: (context)=> LoginPage()));
        }, icon: Icon(Icons.arrow_back, size: 28 ))
      ),
      body: SingleChildScrollView(
        child: SafeArea(child: 
          Center(
            child: Padding(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                children: [ 
                  Text('Forget Password', style: 
                        TextStyle(fontSize: 30, fontWeight: FontWeight.bold),),
        
                  SizedBox(height: 50,),
                  Text("Enter email associated with your account and we'll send and email with intructions to reset your password"),
        
                  SizedBox(height: 50,),
                   TextField(
                    decoration: InputDecoration(
                      labelText: 'Enter your Email' , 
                        labelStyle: TextStyle(color: Colors.grey.shade700),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey.shade500),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey.shade500),
                      ),
                    ),
                    keyboardType: TextInputType.emailAddress,
                   ),
        
                  SizedBox(height: 100,),
                   ElevatedButton(onPressed: (){
                    //Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> VerificationCodePage()),);
                      Navigator.pushNamed(context, '/verification');
                   },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: button_color,
                      foregroundColor: Colors.white,
                      minimumSize: Size(100, 50),
                    ), 
                    child: Text('Confirm', style: TextStyle(color: Colors.white),),
                    )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}