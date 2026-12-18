import 'package:aliakhz_assignment1/screens/signin_screen.dart';
import 'package:flutter/material.dart';

class CreateAccountScreen extends StatefulWidget {
  @override
  State<CreateAccountScreen> createState() => CreateAccountScreenState();
}

class CreateAccountScreenState extends State<CreateAccountScreen> {
  bool password = true;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        body: Column(
          children: [
            Expanded(
              flex: 5,
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("images/fruits_bg.png"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 48,
                    left: 16,
                    child: IconButton(
                      icon: Icon(Icons.arrow_back, size: 24, color: Colors.white),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  )
                ],
              ),
            ),
            Expanded(
              flex: 7,
              child: Transform.translate(
                //
                offset: Offset(0, -30),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),
                    color: Colors.white,
                  ),
                  // حل مشكلة A RenderFlex overflowed by 47 pixels on the bottom
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 16),
                          createAccountHeader(),
                          SizedBox(height: 16),
                          nameFields(),
                          SizedBox(height: 16),
                          emailField(),
                          SizedBox(height: 16),
                          passwordField(),
                          SizedBox(height: 12),
                          termsText(),
                          SizedBox(height: 16),
                          createAccountButton(),
                          SizedBox(height: 16),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
    );
  }

  Widget createAccountHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Create your account",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            fontFamily: "Poppins",
            color: Colors.black,
          ),
        ),
        Container(
          width: 35,
          height: 35,
          decoration: BoxDecoration(
            color: Colors.black,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            alignment: Alignment.center,
            icon: Icon(Icons.close, size: 20, color: Colors.white),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
      ],
    );
  }

  Widget nameFields() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Color(0xFFE67F1E), width: 1),
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: "First name",
                hintStyle: TextStyle(color: Colors.black, fontSize: 15),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              ),
            ),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: Container(
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Color(0xFFE67F1E), width: 1),
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Last name",
                hintStyle: TextStyle(color: Colors.black, fontSize: 15),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget emailField() {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Color(0xFFE67F1E), width: 1),
      ),
      child: TextField(
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(
          hintText: "name@gmail.com",
          hintStyle: TextStyle(color: Colors.black, fontSize: 15),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
      ),
    );
  }

  Widget passwordField() {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Color(0xFFE67F1E), width: 1),
      ),
      child: TextField(
        obscureText: password,
        decoration: InputDecoration(
          hintText: "••••••",
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          suffixIcon: IconButton(
            icon: Icon(
              password ? Icons.visibility_off : Icons.visibility,
              color: Colors.grey,
            ),
            onPressed: () {
              setState(() {
                password = !password;
              });
            },
          ),
        ),
      ),
    );
  }

  Widget termsText() {
    return Center(
      //كل نص هو مستقل بستايل خاص فيه
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: TextStyle(
            fontSize: 14,
            color: Colors.black,
            fontFamily: "Poppins",
          ),
          children: [
            TextSpan(text: "By tapping Sign up you accept all\n"),
            TextSpan(
              text: "terms",
              style: TextStyle(color: Color(0xFFE67F1E)),
            ),
            TextSpan(text: " and "),
            TextSpan(
              text: "condition",
              style: TextStyle(color: Color(0xFFE67F1E)),
            ),
          ],
        ),
      ),
    );
  }

  Widget createAccountButton() {
    return TextButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => SignInScreen()),
        );
      },
      child: Container(
        height: 60,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xFFFEC54B),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Center(
          child: Text(
            "CREATE AN ACCOUNT",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              fontFamily: "Poppins",
              color: Colors.black,
              letterSpacing: 1.2,
            ),
          ),
        ),
      ),
    );
  }

}