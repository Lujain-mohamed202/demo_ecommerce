import 'package:demo_ecommerce/providers/auth_provider.dart';
import 'package:demo_ecommerce/screens/login_screen.dart';
import 'package:demo_ecommerce/widgets/custom_text_field.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignupScreen extends StatelessWidget {
  new({super.key});

  final formkey = GlobalKey<FormState>();
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final phone = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 89, 22, 101),
        centerTitle: true,
        title: Text(
          "Sign Up",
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
                Controller: name,
                hint: "Name",
                prefixIcon: Icons.person,
              ),
              CustomTextField(
                Controller: email,
                hint: "Email",
                prefixIcon: Icons.email,
              ),
              CustomTextField(
                Controller: phone,
                hint: "Phone",
                prefixIcon: Icons.phone,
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
                    final success = await provider.signup(
                      name: name.text,
                      email: email.text,
                      phone: phone.text,
                      password: password.text,
                    );

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("${provider.authModel?.message}")),
                    );

                    if (success) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    }
                  }
                },
                child: Text("Sign Up", style: TextStyle(color: const Color.fromARGB(255, 89, 22, 101),)),
              ),
              MaterialButton(onPressed: ()
              {
                 Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );

              },child: Text("Already have account ? Sign In",style: TextStyle(color:  const Color.fromARGB(255, 89, 22, 101),),))
            ],
          ),
        ),
      ),
    );
  }
}
