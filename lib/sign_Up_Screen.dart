import 'package:flutter/material.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height: 600,
          width: 300,
          color: const Color.fromARGB(255, 146, 124, 123),
          child: Column(
            children: [
              Text("Sign up", style: TextStyle(fontSize: 60)),
              const SizedBox(height: 20),
              Text(
                "Sign up to continue",
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w300),
              ),
              const SizedBox(height: 20),

              TextField(
                decoration: InputDecoration(
                  hintText: "name",
                  hintStyle: TextStyle(fontSize: 20),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                decoration: InputDecoration(
                  hintText: "email",
                  hintStyle: TextStyle(fontSize: 20),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                decoration: InputDecoration(
                  hintText: "passowrd",
                  hintStyle: TextStyle(fontSize: 20),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.amberAccent,
                  backgroundColor: Colors.lightBlueAccent,
                  fixedSize: Size(250, 30),
                  shape: RoundedRectangleBorder(),
                ),
                onPressed: () {},
                child: Text("Sign up"),
              ),
              Row(
                children: [
                  Checkbox(value: false,
                  fillColor: WidgetStatePropertyAll(Colors.red),
                   onChanged: null),
                  Text("Remember me"),
                ],
              ),
              Row(
                children: const [
                  Expanded(child: Divider(thickness: 1,)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal:8.0),
                    child: Text(
                      "ACCESS QUICKLY",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Expanded(child: Divider(thickness: 1)),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  socialButton("Google"),
                  socialButton("Linkedin"),
                  socialButton("SSO"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget socialButton(String platform) {
    return ElevatedButton(
      onPressed: () {
        // Add functionality for social button here
      },
      child: Text(platform),
    );
  }
}
