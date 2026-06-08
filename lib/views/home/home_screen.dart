import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mxpertz_task/core/const/app_colors.dart';
import 'package:mxpertz_task/core/utils/show_snackbar.dart';
import 'package:mxpertz_task/notifier/is_signin_executed.dart';
import 'package:mxpertz_task/views/auth/login_screen.dart';
import 'package:mxpertz_task/views/home/banner_slider.dart';
import 'package:mxpertz_task/views/home/category_grid.dart';
import 'package:mxpertz_task/views/home/category_tab.dart';
import 'package:mxpertz_task/views/home/home_bottom_nav.dart';
import 'package:mxpertz_task/views/home/product_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      bottomNavigationBar: const HomeBottomNav(),

      body: ValueListenableBuilder(
        valueListenable: isSigninExecuted,
        builder: (context, value, child) {
          if (value) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (context.mounted) {
                showSnackbar(context, true);
              }
            });
          }
          return const SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  HomeHeader(),
                  BannerSlider(),
                  CategoryTabs(),
                  CategoryGrid(),
                  ProductSection(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.menu),
              const Spacer(),
              SvgPicture.asset("assets/images/logo.svg", height: 35),
              const Spacer(),
              const Icon(Icons.search),
              const SizedBox(width: 16),
              const Icon(Icons.qr_code_scanner),
              const SizedBox(width: 16),
              GestureDetector(
                onTap: () {
                  FirebaseAuth.instance.signOut();
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                    (route) => true,
                  );
                },
                child: const Icon(Icons.logout, color: AppColors.error),
              ),
            ],
          ),

          const SizedBox(height: 24),

          const Align(
            alignment: Alignment.centerLeft,
            child: Text("Hi, Andrea", style: TextStyle(fontSize: 22)),
          ),

          const SizedBox(height: 8),

          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "What are you looking for today?",
              style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
