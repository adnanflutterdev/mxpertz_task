import 'package:flutter/material.dart';
import 'package:mxpertz_task/core/const/app_colors.dart';

OutlineInputBorder border({required Color color, double width = 1}) =>
    OutlineInputBorder(
      borderRadius: .circular(12),
      borderSide: BorderSide(width: width, color: color),
    );

InputDecorationThemeData inputDecorationThemeData = InputDecorationThemeData(
  filled: true,
  errorBorder: border(color: AppColors.error),
  prefixIconColor: AppColors.secondary,
  suffixIconColor: AppColors.secondary,
  fillColor: AppColors.white,
  focusedErrorBorder: border(color: AppColors.error),
  enabledBorder: border(color: AppColors.border),
  focusedBorder: border(color: AppColors.primary),
  hintStyle: TextStyle(color: AppColors.disabled),
);