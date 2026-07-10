import 'package:flutter/material.dart';
import 'package:mascan_travel/screens/user_screens/1_auth/widgets/LiquidButton.dart';
import 'package:mascan_travel/screens/user_screens/1_auth/widgets/LiquidTextField.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1FA5FF), Color(0xFF9CBAED), Color(0xFF1053FF)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const IOSLiquidTextField(
                  hintText: "Email",
                  prefixIcon: Icons.email_outlined,
                ),
                const SizedBox(height: 20),
                const IOSLiquidTextField(
                  hintText: "Password",
                  prefixIcon: Icons.lock_outline,
                  obscureText: true,
                ),

                const SizedBox(height: 20),
                const IOSLiquidTextField(
                  hintText: "Confirm",
                  prefixIcon: Icons.lock_outline,
                  obscureText: true,
                ),

                const SizedBox(height: 20),

                LiquidButton(actionName: "Register", onPressed: () {}),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
