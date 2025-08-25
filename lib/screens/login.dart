import 'package:flutter/material.dart';
import 'package:my_first_app/screens/home.dart';
import 'package:flutter/gestures.dart';
import 'package:my_first_app/screens/signup_screen.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  bool hiddenpassword = true;
  bool confirmhiddenpassword = true;

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  // void dispose() {

  //   emailController.dispose();
  //   passwordController.dispose();

  //   super.dispose();
  // }

  // List<String> emails = ["someone@gmail.com" , "someone_else@gmail.com"];
  // List<String> passwords = ["password123" , "mypassword456"];

  Map<String, String> useraccounts = {
    "someone@gmail.com": "password123",
    "someone_else@gmail.com": "mypassword456",
  };
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true, // Important for keyboard
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20), // Better padding
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                SizedBox(height: 20),
                Image.asset("assets/shopping.png", height: 200, width: 200),
                // Hero(
                //   tag: "appLogo",
                //   child: Image.asset(
                //     "assets/shopping.png",
                //     height: 200,
                //     width: 200,  // smaller size in final position
                //   ),
                // ),
                SizedBox(height: 10),
                // Email
                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    if (!value.contains("@")) {
                      return "Email must include @";
                    }
                    if (!useraccounts.containsKey(value)) {
                      return 'Email not found';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: "Email",
                    labelStyle: TextStyle(
                      color: Color.fromARGB(255, 13, 94, 214),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 13, 94, 214),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),

                // Password
                TextFormField(
                  controller: passwordController,
                  obscureText: hiddenpassword,
                  textInputAction: TextInputAction.next,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    String email = emailController.text;
                    if (!useraccounts.containsKey(email)) {
                      return 'Enter a valid email first';
                    }
                    if (useraccounts[email] != value) {
                      return 'Incorrect password';
                    }

                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: "Password",
                    labelStyle: TextStyle(
                      color: Color.fromARGB(255, 13, 94, 214),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(
                        color: Color.fromARGB(255, 13, 94, 214),
                      ),
                    ),
                    suffixIcon: IconButton(
                      onPressed: togglePasswordVisibility,
                      icon: Icon(
                        hiddenpassword
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (context) => AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          backgroundColor: Colors.white,
                          title: Text("Success"),
                          content: Text("Account sign-in successfully"),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const Homepage(),
                                  ),
                                );
                              },
                              child: const Text(
                                "Close",
                                style: TextStyle(
                                  color: Color.fromARGB(255, 13, 94, 214),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(builder: (context) => const Homepage()),
                      // );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 13, 94, 214),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    fixedSize: Size(150, 50),
                  ),
                  child: Text(
                    "Sign In",
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                ),
                SizedBox(height: 20),

                // Login Prompt (RichText)
                RichText(
                  text: TextSpan(
                    text: "Don't have an account? ",
                    style: TextStyle(color: Colors.black),
                    children: [
                      TextSpan(
                        text: "Sign Up",
                        style: TextStyle(
                          color: Colors.blue,
                          decoration: TextDecoration.underline,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const Signupp(),
                              ),
                            );
                          },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void togglePasswordVisibility() {
    hiddenpassword = !hiddenpassword;
    setState(() {});
  }

  // bool checkemail(){
  //   for (String email in emails){
  //     if (emailController.text == email){
  //       return true;
  //     }
  //   }
  //   return false;
  // }

  // bool checkpassword(){
  //   for (String password in passwords){
  //     if (passwordController.text == password){
  //       return true;
  //     }
  //   }
  //   return false;
  // }
}
