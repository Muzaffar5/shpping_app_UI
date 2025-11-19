import 'package:flutter/material.dart';
import 'package:shopping_store/pages/module01/forget_password.dart';
import 'package:shopping_store/pages/module01/login_page.dart';
import 'package:shopping_store/pages/module01/new_password_page.dart';
import 'package:shopping_store/pages/module01/sign_up_page.dart';
import 'package:shopping_store/pages/module01/verification_code_page.dart';
import 'package:shopping_store/pages/module01/welcome_page.dart';
import 'package:shopping_store/pages/module02/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
      
      routes: {
        '/loginpage' : (context) => LoginPage(),
        '/signup' : (context)=> SignUpPage(),
        '/forgetpassword':(context) => ForgetPassword(),
        '/verification':(context) => VerificationCodePage(),
        '/newpassword':(context) => NewPasswordPage(),
      },
      
    );
  }
}

