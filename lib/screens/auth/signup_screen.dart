import 'package:flutter/material.dart';
import '../../extension/nav.dart';
import '../home_screen.dart';
import 'login_screen.dart';
import '../../core/colors.dart';
import '../../widgets/custom_textfield.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text("Sign Up"),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(12),
            height: height * 0.5,
            decoration: BoxDecoration(
              color: AppColors.card,
              boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 4)],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CustomTextField(
                  hint: "Enter your email",
                  icon: Icons.email,
                  controller: emailController,
                ),
                CustomTextField(
                  hint: "Enter your password",
                  icon: Icons.password,
                  controller: passwordController,
                  isObscure: true,
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      minimumSize: const Size(double.infinity, 50)),
                  onPressed: () {
                
                    context.pushAndDelete(HomeScreen());
                  },
                  child: const Text("Sign Up & Enter"),
                ),
                TextButton(
                  onPressed: () => context.pushAndDelete(LoginScreen()),
                  child: const Text("Have an account? Login"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
