import 'package:aliakhz_assignment1/screens/signin_screen.dart';
import 'package:flutter/material.dart';

import 'create_account_screen.dart';

class OnboardingScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        backgroundColor: Color(0xFFFBFBFB),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              SizedBox(height: 120),
              Image.asset("images/delivery.png"),
              SizedBox(height: 50),
              Text(
                "Fast and responsibily\ndelivery by our courir",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Poppins",
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 16),
              Text(
                "Lorem ipsum dolor sit amet, consectetur"
                    "\nadipiscing elit, sed do eiusmod tempor",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 36),
              createAccountButton(context),
              SizedBox(height: 16),
              loginButton(context),
            ],
          ),
        ),
    );
  }

  Widget createAccountButton(BuildContext context) {
    return TextButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => CreateAccountScreen()),
        );
      },
      child: Container(
        height: 60,
        width: double.infinity, //319,
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Center(
          child: Text(
            "CREATE AN ACCOUNT",
            style: TextStyle(
              fontFamily: "Poppins",
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.2,
            ),
          ),
        ),
      ),
    );
  }

  Widget loginButton(BuildContext context) {
    return TextButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => SignInScreen()),
        );
      },
      child: Container(
        height: 60,
        width:double.infinity,
        decoration: BoxDecoration(
         // color: Colors.black,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.black,width: 2)
        ),
        child: Center(
          child: Text(
            "LOGIN",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black,
              letterSpacing: 1.2,
              fontFamily: "Poppins",
            ),
          ),
        ),
      ),
    );
  }
}