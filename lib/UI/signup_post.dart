import 'package:dart_practice/providers/signup_providers.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignupPost extends StatefulWidget {
  const SignupPost({super.key});

  @override
  State<SignupPost> createState() => _SignupPostState();
}

class _SignupPostState extends State<SignupPost> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  SignupProvider get provider =>
      Provider.of<SignupProvider>(context, listen: false);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text('Sign Up'))),
      body: Column(
        children: [
          SizedBox(height: 100),
          Center(
            child: SizedBox(
              height: 50,
              width: 350,
              child: TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                  hint: Text('Email'),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),
          ),

          SizedBox(height: 20),
          Center(
            child: SizedBox(
              height: 50,
              width: 350,
              child: TextFormField(
                controller: passwordController,
                decoration: InputDecoration(
                  hint: Text('Password'),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              provider.signup(emailController.text, passwordController.text);
            },
            child: Text('Sign Up'),
          ),
        ],
      ),
    );
  }
}
