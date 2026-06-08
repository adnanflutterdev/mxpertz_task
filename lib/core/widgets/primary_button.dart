import 'package:flutter/material.dart';
import 'package:mxpertz_task/core/const/app_colors.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.fullWidth = true,
    this.height = 56,
    this.foregroundColor,
    this.fontSize = 18,
    this.isLoading = false,
  });
  final Function()? onPressed;
  final String label;
  final bool fullWidth;
  final double height;
  final Color? foregroundColor;
  final double? fontSize;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: fullWidth ? double.infinity : null,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.secondary,
          foregroundColor: foregroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(height / 2),
          ),
        ),

        child: isLoading
            ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(color: AppColors.white),
              )
            : Text(
                label,
                style: TextStyle(
                  fontSize: fontSize,
                  color: AppColors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }
}
