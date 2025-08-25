import 'package:flutter/material.dart';
import 'package:my_first_app/screens/signup_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 1), () {
      Navigator.pushReplacement(
        // ignore: use_build_context_synchronously
        context,
        // MaterialPageRoute(builder: (_) => Signup()),
        PageRouteBuilder(
          transitionDuration: Duration(seconds: 2), // 👈 control Hero speed
          pageBuilder: (_, __, ___) => Signupp(),
        ),
      );
    });

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Hero(
          tag: "appLogo",
          child: Image.asset(
            "assets/shopping.png",
            width: 300, // big size
          ),
        ),
      ),
    );
  }
}
