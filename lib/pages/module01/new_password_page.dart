import 'package:flutter/material.dart';
import 'package:shopping_store/pages/module01/colors.dart';
import 'package:shopping_store/pages/module01/login_page.dart';
import 'package:shopping_store/pages/module01/verification_code_page.dart';

class NewPasswordPage extends StatelessWidget {
  const NewPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.of(context).pop( MaterialPageRoute(builder: (context)=> VerificationCodePage()));
        }, icon: Icon(Icons.arrow_back, size: 28 ))
      ),
      body: SingleChildScrollView(
        child: SafeArea(child: 
          Center(
            child: Padding(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                children: [ 
                  Text('Create New Password', style: 
                        TextStyle(fontSize: 30, fontWeight: FontWeight.bold),),
        
                  SizedBox(height: 50,),
                  Text("Your new password must be different from previously used password"),
        
                  SizedBox(height: 50,),
                   TextField(
                    decoration: InputDecoration(
                      labelText: 'New Password' , 
                        labelStyle: TextStyle(color: Colors.grey.shade700),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey.shade500),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey.shade500),
                      ),
                    ),
                   ),
        
                   SizedBox(height: 40,),
                   TextField(
                    decoration: InputDecoration(
                      labelText: 'Confirm Password' , 
                        labelStyle: TextStyle(color: Colors.grey.shade700),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey.shade500),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey.shade500),
                      ),
                    ),
                   ),
        
                  SizedBox(height: 100,),
                   ElevatedButton(onPressed: (){
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> VerificationCodePage()),);
        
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