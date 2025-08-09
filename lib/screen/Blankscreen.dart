import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:single_page_implementation/contants/app_colors.dart';
import 'package:single_page_implementation/contants/app_dimensions.dart';
import 'package:single_page_implementation/contants/app_font_styles.dart';
import 'package:single_page_implementation/contants/app_strings.dart';
import 'package:single_page_implementation/cubit/user_info/user_info_cubit.dart';

class Blankscreen extends StatefulWidget {
  const Blankscreen({super.key});

  @override
  State<Blankscreen> createState() => _BlankscreenState();
}

class _BlankscreenState extends State<Blankscreen> {
  @override
  Widget build(BuildContext context) {
    final state = context.watch<PersonalInfoCubit>().state;
    return Scaffold(
      extendBodyBehindAppBar: true,
      extendBody: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        toolbarHeight: AppDimensions.dim90.h,
        title: Text(AppStrings.personalInformation,
        style: TextStyle(
          color: AppColors.colorFFFFFF,
          fontSize: AppFontStyles.fontSize22,
          fontVariations: [
            AppFontStyles.boldFontVariation
          ],
        ),),
      ),
      body: Container(
        decoration: BoxDecoration(
          color: AppColors.color584861
        ),
        padding: EdgeInsets.all(AppDimensions.dim20.h),
        child: ListView(
          children: [
            Text("Gender: ${state.selectedGender}",
            style: TextStyle(
              color: AppColors.colorFFFFFF,
              fontSize: AppFontStyles.fontSize22,
              fontVariations: [
                AppFontStyles.boldFontVariation
              ], 
            ),),
            SizedBox(height: AppDimensions.dim10),
            Text("Height: ${state.height}",
            style: TextStyle(
              color: AppColors.colorFFFFFF,
              fontSize: AppFontStyles.fontSize22,
              fontVariations: [
                AppFontStyles.boldFontVariation
              ], 
            ),),
            SizedBox(height: AppDimensions.dim10),
            Text("Weight: ${state.weight}",
            style: TextStyle(
              color: AppColors.colorFFFFFF,
              fontSize: AppFontStyles.fontSize22,
              fontVariations: [
                AppFontStyles.boldFontVariation
              ], 
            ),),
            SizedBox(height: AppDimensions.dim10),
            Text("Age: ${state.age}",
            style: TextStyle(
              color: AppColors.colorFFFFFF,
              fontSize: AppFontStyles.fontSize22,
              fontVariations: [
                AppFontStyles.boldFontVariation
              ], 
            ),),
          ],
        ),
      ),
    );
  }
}