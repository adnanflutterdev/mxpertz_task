import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mxpertz_task/core/const/app_colors.dart';
import 'package:mxpertz_task/data/welcome_page_data.dart';
import 'package:mxpertz_task/models/page_data.dart';
import 'package:mxpertz_task/views/auth/login_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final PageController _controller = PageController();
  @override
  Widget build(BuildContext context) {
    double height = (2 / 5) * (MediaQuery.of(context).size.height);
    return Scaffold(
      backgroundColor: AppColors.secondary,
      body: SafeArea(
        child: PageView.builder(
          controller: _controller,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: welcomePages.length,
          itemBuilder: (context, index) {
            PageData data = welcomePages[index];
            return Stack(
              children: [
                Positioned(
                  left: 15,
                  right: 10,
                  bottom: height + 30,
                  child: SvgPicture.asset(data.image),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: height,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(40),
                      ),
                      color: AppColors.white,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 30,
                    ),
                    child: Column(
                      children: [
                        Text(
                          data.title,
                          style: TextStyle(
                            fontSize: 20,
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 30),
                        Text(
                          data.content,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: AppColors.secondaryText),
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginScreen(),
                              ),
                            );
                          },
                          child: Text(
                            'Skip>>',
                            style: TextStyle(
                              fontSize: 16,
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 10,
                  right: 20,
                  child: GestureDetector(
                    onTap: () {
                      if (index == welcomePages.length - 1) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      } else {
                        _controller.animateToPage(
                          index + 1,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeIn,
                        );
                      }
                    },
                    child: SvgPicture.asset('assets/icons/next_arrow.svg'),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
