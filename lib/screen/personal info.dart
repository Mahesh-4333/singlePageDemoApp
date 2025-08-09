import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:single_page_implementation/contants/app_colors.dart';
import 'package:single_page_implementation/contants/app_dimensions.dart';
import 'package:single_page_implementation/contants/app_font_styles.dart';
import 'package:single_page_implementation/contants/app_strings.dart';
import 'package:single_page_implementation/cubit/custom_button/custom_button_cubit.dart';
import 'package:single_page_implementation/cubit/user_info/user_info_cubit.dart';
import 'package:single_page_implementation/screen/Blankscreen.dart';
import 'package:single_page_implementation/screen/widget/custom_button.dart';
import 'package:single_page_implementation/screen/widget/custom_radio_selection.dart';
import 'package:single_page_implementation/screen/widget/custom_text_field.dart';

class perssonal extends StatefulWidget {
  const perssonal({super.key});

  @override
  State<perssonal> createState() => _perssonalState();
}

class _perssonalState extends State<perssonal> {
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  String selectedGender = ''; // This should be updated by CustomRadioSelection
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      extendBody: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        toolbarHeight: AppDimensions.dim100.h,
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
          top: AppDimensions.dim140.h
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
              sufixText: "",
              selectedGender: "",
              controller:heightController,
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
              hintText: AppStrings.enterYourweight, 
              sufixText: "",
              selectedGender: "",
              controller:weightController,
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
              hintText: AppStrings.enterYourAge, 
              sufixText: AppStrings.inYears,
              selectedGender: "",
              controller:ageController,
            ),
            //Spacer(),
            SizedBox(height: AppDimensions.dim130.h,),
            CustomCubitButton<ButtonStateCubit, bool>(
              label: AppStrings.next,
              onPressed: () {
                final cubit = context.read<PersonalInfoCubit>();

                  cubit.updateHeight(heightController.text);
                  cubit.updateWeight(weightController.text);
                  cubit.updateAge(ageController.text);
                 Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Blankscreen(),
                  ),
                );
              },
             // enableCondition: (state) => state == true,
            )
          ],
        ),
      )
    );
  }
}