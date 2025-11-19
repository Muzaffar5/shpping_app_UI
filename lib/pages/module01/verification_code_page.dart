import 'package:flutter/material.dart';
import 'package:shopping_store/pages/module01/colors.dart';
import 'package:shopping_store/pages/module01/forget_password.dart';

class VerificationCodePage extends StatelessWidget {
  const VerificationCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.of(context).pop( MaterialPageRoute(builder: (context)=> ForgetPassword()));
        }, icon: Icon(Icons.arrow_back, size: 30,),)
      ),
      body: SingleChildScrollView(
        child: SafeArea(child: 
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                
                SizedBox(height: 30,),
                Text('Verification Code', 
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold) ,),
                SizedBox(height: 10,),
        
                Text('Please enter the verification code we sent to your email address.'),
                SizedBox(height: 40,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(4, (index){
                  return Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      //color: Colors.amber,
                      border: Border.all(color: Colors.black45),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        counterText: ' ',
                      ),
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                    ),
                  );
                }),),
        
                SizedBox(height: 100,),
                Center(
                  child: ElevatedButton(onPressed: (){
                    Navigator.pushNamed(context, '/newpassword');
                  },
                    style: ElevatedButton.styleFrom(
                      
                      backgroundColor: button_color,
                      foregroundColor: Colors.white,
                      minimumSize: Size(100, 50),
                    ), 
                    child: Text('Next', style: TextStyle(color: Colors.white),),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}