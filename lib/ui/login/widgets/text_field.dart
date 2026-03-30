
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/utiles/app_colors.dart';
import '../../../providers/theme_provider.dart';

class CustomTextFormField extends StatefulWidget {
  final String? hintText;
  final TextInputType ?keyboardType;
  final TextInputAction ?textInputAction;
  final TextEditingController ?controller;
  final String? Function(String?)? validator;
  final bool ?isPassword;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final int?maxLines;
  final Function(String)? onChanged;

  const CustomTextFormField({
    super.key,
     this.hintText,
     this.keyboardType,
     this.textInputAction,
     this.controller,
    this.validator,
    this.isPassword = false,
     this.prefixIcon,
    this.suffixIcon,
    this.maxLines,
    this.onChanged
  });

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool isShowPassword = false;

  @override
  Widget build(BuildContext context) {
    ThemeProvider themeProvider=Provider.of<ThemeProvider>(context);
    return TextFormField(
      onChanged:widget.onChanged ,
      maxLines:widget.maxLines??1 ,

      autocorrect: true,
      cursorColor: AppColors.blueFourColor,
      cursorRadius: Radius.circular(16),
      controller: widget.controller,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      validator: widget.validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      obscureText: widget.isPassword!?!isShowPassword:isShowPassword,
      // obscuringCharacter: '*',
      onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      style:  TextStyle(
        fontSize: 16,
        fontWeight: .w400,
        color: themeProvider.isDark?Color(0xffD6D6D6):Colors.black
      ),

      decoration: InputDecoration(
        errorStyle: TextStyle(
          color: Colors.red,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),

        hintText: widget.hintText,
        hintStyle:  themeProvider.isDark?Theme.of(context).textTheme.headlineLarge:Theme.of(context).textTheme.headlineLarge,
        filled: true,
        fillColor: themeProvider.isDark?Colors.transparent: AppColors.whiteColor,
        prefixIcon:widget.prefixIcon ,
        prefixIconColor: themeProvider.isDark?AppColors.lightGreyColor: AppColors.blackColor,
        suffixIcon: widget.isPassword!
            ? IconButton(
          onPressed: () {
            setState(() {
              isShowPassword = !isShowPassword;
            });
          },
          icon: Icon(
            !isShowPassword ? Icons.visibility : Icons.visibility_off,
            color:themeProvider.isDark?AppColors.lightGreyColor: AppColors.blackColor,
          ),
        )
            : widget.suffixIcon,
        border: OutlineInputBorder(

          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.lightGreyColor, width: 1),
        ),
        enabledBorder: OutlineInputBorder(

          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color:themeProvider.isDark?AppColors.blueTwoColor:AppColors.whiteColor , width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.lightGreyColor, width: 1),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.lightGreyColor, width: 1),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.redColor, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: AppColors.redColor, width: 1),
        ),
      ),
    );
  }
}
