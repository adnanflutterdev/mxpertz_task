import 'package:flutter/material.dart';
import 'package:mxpertz_task/core/const/app_colors.dart';
import 'package:mxpertz_task/core/widgets/app_text_field.dart';
import 'package:mxpertz_task/core/widgets/primary_button.dart';
import 'package:mxpertz_task/core/widgets/social_button.dart';
import 'package:mxpertz_task/service/auth_service.dart';
import 'package:mxpertz_task/views/home/home_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool hidePassword = true;
  bool hideConfirmPassword = true;

  void googleSignin() async {
    bool isSuccess = await AuthService.googleSignin(context);
    if (!mounted) return;
    ScaffoldMessenger.of(context).clearSnackBars();
    if (!isSuccess) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Failed to login!!!',
            style: TextStyle(color: AppColors.onError),
          ),
          backgroundColor: AppColors.error,
        ),
      );
    } else {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
        (route) => true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(surfaceTintColor: Colors.transparent),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
          child: Column(
            children: [
              Text(
                'Create Account',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryText,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                'Sign Up',
                style: TextStyle(
                  fontSize: 18,
                  color: AppColors.primaryText.withValues(alpha: 0.7),
                ),
              ),

              const SizedBox(height: 60),

              const AppTextField(
                hintText: 'Email',
                prefixIcon: Icons.email_outlined,
              ),

              const SizedBox(height: 20),

              AppTextField(
                hintText: 'Password',
                prefixIcon: Icons.lock_outline,
                isObscure: hidePassword,
                suffixIcon: hidePassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                onSuffixIconTapped: () {
                  setState(() {
                    hidePassword = !hidePassword;
                  });
                },
              ),
              const SizedBox(height: 20),
              AppTextField(
                hintText: 'Repeat Password',
                prefixIcon: Icons.lock_outline,
                isObscure: hideConfirmPassword,
                suffixIcon: hideConfirmPassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                onSuffixIconTapped: () {
                  setState(() {
                    hideConfirmPassword = !hideConfirmPassword;
                  });
                },
              ),

              const SizedBox(height: 20),

              const AppTextField(
                hintText: 'Mobile Number',
                prefixIcon: Icons.phone_android,
              ),

              const SizedBox(height: 60),

              PrimaryButton(onPressed: () {}, label: 'NEXT'),

              const SizedBox(height: 35),

              const Text('Or Continue With', style: TextStyle(fontSize: 14)),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(child: SocialButton(icon: SocialIcon.apple)),
                  const SizedBox(width: 15),
                  Expanded(
                    child: SocialButton(
                      icon: SocialIcon.google,
                      onPressed: googleSignin,
                    ),
                  ),
                  const SizedBox(width: 15),
                  const Expanded(
                    child: SocialButton(icon: SocialIcon.facebook),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
