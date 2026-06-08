import 'package:flutter/material.dart';
import 'package:mxpertz_task/core/const/app_colors.dart';

enum SocialIcon { google, facebook, apple }

class SocialButton extends StatelessWidget {
  const SocialButton({super.key, required this.icon, this.onPressed});

  final VoidCallback? onPressed;
  final SocialIcon icon;

  @override
  Widget build(BuildContext context) {
    String image = 'assets/icons/';
    String label = '';
    if (icon == .google) {
      image += 'google.png';
      label = 'Google';
    } else if (icon == .facebook) {
      image += 'facebook.png';
      label = 'Facebook';
    } else {
      image += 'apple.png';
      label = 'Apple';
    }
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: Colors.white,
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, 5),
              blurRadius: 10,
              color: AppColors.shadow20,
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 12),
        child: Column(
          mainAxisAlignment: .center,
          children: [Image.asset(image, height: 30), Text(label)],
        ),
      ),
    );
  }
}
