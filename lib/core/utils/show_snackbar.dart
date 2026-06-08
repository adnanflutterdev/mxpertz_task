import 'package:flutter/material.dart';
import 'package:mxpertz_task/core/const/app_colors.dart';

void showSnackbar(BuildContext context, bool isSuccess) {
  ScaffoldMessenger.of(context).clearSnackBars();
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        isSuccess ? 'You logged in successfully' : 'Failed to login!!!',
        style: TextStyle(
          color: isSuccess ? AppColors.onSuccess : AppColors.onError,
        ),
      ),
      backgroundColor: isSuccess ? AppColors.success : AppColors.error,
    ),
  );
}
