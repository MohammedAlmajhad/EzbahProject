import 'package:flutter/material.dart';
import '../../extension/nav.dart';
import '../../services/supabase_service.dart';
import '../../widgets/custom_textfield.dart';
import '../home_screen.dart';
import 'signup_screen.dart';
import '../../core/colors.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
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
      appBar: AppBar(backgroundColor: AppColors.primary, title: Text("Login")),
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
                      minimumSize: Size(double.infinity, 50)),
                  onPressed: () async {
                    try {
                      await Database().login(
                          email: emailController.text,
                          password: passwordController.text);
                      context.pushAndDelete(HomeScreen());
                    } catch (e) {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(SnackBar(content: Text(e.toString())));
                    }
                  },
                  child: Text("Login"),
                ),
                TextButton(
                  onPressed: () => context.pushAndDelete(SignupScreen()),
                  child: Text("Don't have an account? Sign Up"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
