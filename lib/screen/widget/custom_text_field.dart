import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:single_page_implementation/contants/app_colors.dart';
import 'package:single_page_implementation/contants/app_dimensions.dart';
import 'package:single_page_implementation/contants/app_font_styles.dart';

class CustomTextField extends StatelessWidget {
  //final String label;
  final String hintText;
  final String sufixText;
  final TextEditingController controller;
  final bool readOnly;
  final VoidCallback? onTap;
  final TextInputType keyboardType;
  String selectedGender = '';
  final heightController = TextEditingController();
  final weightController = TextEditingController();
  final ageController = TextEditingController();


  CustomTextField({
    super.key,
    required this.hintText,
    required this.controller,
    this.readOnly = false,
    this.onTap,
    this.keyboardType = TextInputType.text, 
    required this.sufixText,
    required this.selectedGender,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
       SizedBox(height: AppDimensions.dim12.h),
        TextField(
          controller: controller,
          readOnly: readOnly,
          onTap: onTap,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hintText,
            filled: true,
            hintStyle: TextStyle(
              color: AppColors.color50FFFFFF,
              fontSize: AppDimensions.dim14.sp,
              fontFamily: AppFontStyles.urbanistFontFamily,
              fontVariations: [AppFontStyles.regularFontVariation]
            ),
            suffixText: sufixText,
            suffixStyle: TextStyle(
              color: AppColors.color50FFFFFF,
              fontSize: AppDimensions.dim14.sp,
              fontFamily: AppFontStyles.urbanistFontFamily,
              fontVariations: [AppFontStyles.regularFontVariation]
            ),
            fillColor: AppColors.color9982A6,
            contentPadding: EdgeInsets.symmetric(horizontal: AppDimensions.dim16.h, vertical: AppDimensions.dim12.h),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radius_50),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}