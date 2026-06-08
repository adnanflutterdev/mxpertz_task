import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mxpertz_task/core/const/app_colors.dart';
import 'package:mxpertz_task/core/widgets/app_text_field.dart';
import 'package:mxpertz_task/core/widgets/primary_button.dart';
import 'package:mxpertz_task/core/widgets/social_button.dart';
import 'package:mxpertz_task/service/auth_service.dart';
import 'package:mxpertz_task/views/auth/otp_verification_screen.dart';
import 'package:mxpertz_task/views/auth/signup_screen.dart';
import 'package:mxpertz_task/views/home/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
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
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30),
          child: Column(
            children: [
              SvgPicture.asset('assets/images/logo.svg', height: 80),
              const SizedBox(height: 30),
              Text(
                'Welcome back!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryText,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Login to continue',
                style: TextStyle(fontSize: 16, color: AppColors.primaryText),
              ),
              const SizedBox(height: 40),
              const AppTextField(
                hintText: 'Phone number',
                prefixIcon: Icons.phone_android,
              ),
              const SizedBox(height: 30),
              PrimaryButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const OtpVerificationScreen(),
                    ),
                  );
                },
                label: 'GET OTP',
              ),
              const SizedBox(height: 50),
              const Text('or Continue With'),
              const SizedBox(height: 50),
              Row(
                mainAxisAlignment: .center,
                children: [
                  SocialButton(
                    onPressed: googleSignin,
                    icon: SocialIcon.google,
                  ),
                  const SizedBox(width: 20),
                  const SocialButton(icon: SocialIcon.facebook),
                ],
              ),

              const SizedBox(height: 50),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'Don\'t have an account? ',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.secondaryText,
                      ),
                    ),
                    WidgetSpan(
                      alignment: .middle,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SignUpScreen(),
                            ),
                          );
                        },
                        child: Text(
                          'SIGN UP',
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColors.secondary,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.secondary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
