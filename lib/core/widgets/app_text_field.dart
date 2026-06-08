import 'package:flutter/material.dart';
import 'package:mxpertz_task/core/const/app_colors.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    this.label,
    this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.controller,
    this.onSuffixIconTapped,
    this.isObscure = false,
    this.textInputType,
    this.textStyle,
    // this.iconWidth,
    this.focusNode,
    // this.isReadOnly = false,
    this.unfocousOnTapOutside = false,
    this.onTap,
    this.iconSize = 20,
    this.iconColor,
    this.disableBorder = false,
    this.validator,
  });
  final String? label;
  final double iconSize;
  final Color? iconColor;
  final bool isObscure;
  final String? hintText;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final Function()? onSuffixIconTapped;
  final TextEditingController? controller;
  final TextInputType? textInputType;
  // final double? iconWidth;
  final TextStyle? textStyle;
  final FocusNode? focusNode;
  // final bool isReadOnly;
  final bool unfocousOnTapOutside;
  final Function()? onTap;
  final bool disableBorder;
  final FormFieldValidator<String>? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      focusNode: focusNode,
      // readOnly: isReadOnly,
      controller: controller,
      keyboardType: textInputType,
      obscureText: isObscure,
      decoration: InputDecoration(
        // prefixIconConstraints: BoxConstraints(
        //   maxWidth:
        //       iconWidth ?? (prefixIcon != null ? (iconSize + 20) : 16),
        // ),
        // suffixIconConstraints: BoxConstraints(
        //   maxWidth:
        //       iconWidth ?? (suffixIcon != null ? (iconSize + 20) : 16),
        // ),
        hintText: hintText,
        prefixIcon: IconButton(
          onPressed: () {},
          icon: Icon(
            prefixIcon,
            size: iconSize,
            color: iconColor ?? AppColors.disabled,
          ),
        ),
        suffixIcon: IconButton(
          onPressed: onSuffixIconTapped,
          icon: Icon(
            suffixIcon,
            size: iconSize,
            color: iconColor ?? AppColors.disabled,
          ),
        ),
      ),

      onTap: onTap,
      validator: validator,
      onTapOutside: (event) {
        if (unfocousOnTapOutside) {
          FocusScope.of(context).unfocus();
        }
      },
    );
  }
}
