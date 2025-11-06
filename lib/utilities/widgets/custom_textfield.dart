import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:happy_tailz/utilities/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final int maxline;
  final IconData prefixIcon;
  final bool isPassword;
  final bool number;
  final int length;
  final String? Function(String?)? validator;


  const CustomTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.prefixIcon,
    this.isPassword = false,
    this.validator,
    this.number=false,
    this.length=200,
    this.maxline=1,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: maxline,
      controller: controller,
      obscureText: isPassword,
      keyboardType: number==true?TextInputType.numberWithOptions():TextInputType.text,
      decoration: InputDecoration(
        hintText: label,
          counterText: "",
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.0),
            borderSide: BorderSide(color: Colors.grey)
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: BorderSide(color: AppColors.buttonColor),
        ),
        border: const OutlineInputBorder(

        ),
        prefixIcon: Icon(prefixIcon,color: AppColors.black,),
        filled: true,
        fillColor: Colors.white,
      ),
      maxLength: length,
      validator: validator,

    );
  }
}


class CustomTextFieldReadOnly extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData prefixIcon;
  final bool isPassword;
  final String? Function(String?)? validator;
  final bool readOnly;


  const CustomTextFieldReadOnly({
    super.key,
    required this.controller,
    required this.label,
    required this.prefixIcon,
    required this.readOnly,
    this.isPassword = false,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword,
      readOnly: readOnly,
      decoration: InputDecoration(
        hintText: label,
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15.0),
            borderSide: BorderSide(color: Colors.grey)
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15.0),
          borderSide: BorderSide(color: AppColors.buttonColor),
        ),
        border: const OutlineInputBorder(

        ),
        prefixIcon: Icon(prefixIcon),
        filled: true,
        fillColor: Colors.grey[300],
      ),

      validator: validator,
    );
  }
}


