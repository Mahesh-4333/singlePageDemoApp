import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:single_page_implementation/contants/app_colors.dart';
import 'package:single_page_implementation/contants/app_dimensions.dart';
import 'package:single_page_implementation/contants/app_font_styles.dart';
import 'package:single_page_implementation/contants/app_strings.dart';
import 'package:single_page_implementation/screen/widget/custom_button.dart';
import 'package:single_page_implementation/screen/widget/custom_radio_selection.dart';
import 'package:single_page_implementation/screen/widget/custom_text_field.dart';

class perssonal extends StatefulWidget {
  const perssonal({super.key});

  @override
  State<perssonal> createState() => _perssonalState();
}

class _perssonalState extends State<perssonal> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      extendBody: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: Text("personal information",
        style: TextStyle(
          color: AppColors.colorFFFFFF,
          fontSize: AppFontStyles.fontSize20,
          fontVariations: [AppFontStyles.extraBoldFontVariation]
        ),),
      ),
      body: Container(
        width: double.maxFinite,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.colorB586BE, 
              AppColors.color131313],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
          )
        ),
        padding: EdgeInsets.only(
          top: AppDimensions.dim120.h
        ),
        child: ListView(
          padding: EdgeInsets.all(AppDimensions.defaultPadding),
          children: [
            Text(AppStrings.whatIsYourGender,
            style: TextStyle(
              color: AppColors.colorFFFFFF,
              fontSize: AppFontStyles.fontSize16,
              fontVariations: [AppFontStyles.boldFontVariation]
              ),
            ),
            SizedBox(height: AppDimensions.dim10.h,),
            CustomRadioSelection(),
            SizedBox(height: AppDimensions.dim10.h,),
            Text(AppStrings.howTallAreYou,
            style: TextStyle(
              color: AppColors.colorFFFFFF,
              fontSize: AppFontStyles.fontSize16,
              fontVariations: [AppFontStyles.boldFontVariation]
              ),
            ),
            CustomTextField(
              hintText: AppStrings.enterYourHeight, 
              controller:TextEditingController(),
            ),
            SizedBox(height: AppDimensions.dim10.h,),
            Text(AppStrings.howMuchDoYouWeight,
            style: TextStyle(
              color: AppColors.colorFFFFFF,
              fontSize: AppFontStyles.fontSize16,
              fontVariations: [AppFontStyles.boldFontVariation]
              ),
            ),
            CustomTextField(
              hintText: AppStrings.enterYourHeight, 
              controller:TextEditingController(),
            ),
            SizedBox(height: AppDimensions.dim10.h,),
            Text(AppStrings.whatIsYourAge,
            style: TextStyle(
              color: AppColors.colorFFFFFF,
              fontSize: AppFontStyles.fontSize16,
              fontVariations: [AppFontStyles.boldFontVariation]
              ),
            ),
            CustomTextField(
              hintText: AppStrings.enterYourHeight, 
              controller:TextEditingController(),
            ),
            SizedBox(height: AppDimensions.navBarHeight,),
            CustomCubitButton(
              label: AppStrings.next, 
              onPressed: (){
                //Navigator.pushNamed(context, '/Blankscreen');
              })
          ],
        ),

      )
    );
  }
}