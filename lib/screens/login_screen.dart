import 'package:demo_ecommerce/providers/auth_provider.dart';
import 'package:demo_ecommerce/screens/home.dart';
import 'package:demo_ecommerce/screens/signup_screen.dart';
import 'package:demo_ecommerce/widgets/custom_text_field.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  new({super.key});

  final formkey = GlobalKey<FormState>();

  final email = TextEditingController();
  final password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var provider = context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 89, 22, 101),
        centerTitle: true,
        title: Text(
          "Login",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
      ),
      body: Form(
        key: formkey,
        child: Center(
          child: Column(
            mainAxisAlignment: .center,
            crossAxisAlignment: .center,
            spacing: 10,
            children: [
              Icon(
                Icons.account_circle,
                size: 150,
                color: const Color.fromARGB(255, 89, 22, 101),
              ),

              CustomTextField(
                Controller: email,
                hint: "Email",
                prefixIcon: Icons.email,
              ),

              CustomTextField(
                Controller: password,
                hint: "Password",
                prefixIcon: Icons.lock,
                suffixIcon: Icons.remove_red_eye_rounded,
              ),

              OutlinedButton(
                onPressed: () async {
                  if (!formkey.currentState!.validate())
                    return;
                  else {
                    final success = await provider.login(
                     
                      email: email.text,
                     
                      password: password.text,
                    );

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("${provider.authModel?.message}")),
                    );

                    if (success) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Home()),
                      );
                    }
                  }
                },
                child: Text(
                  "Log In",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 89, 22, 101),
                  ),
                ),
              ),
              MaterialButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SignupScreen()),
                  );
                },
                child: Text(
                  "Don't have account ? Sign Up",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 89, 22, 101),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
