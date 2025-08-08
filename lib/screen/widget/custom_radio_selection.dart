import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:single_page_implementation/contants/app_colors.dart';
import 'package:single_page_implementation/contants/app_dimensions.dart';
import 'package:single_page_implementation/contants/app_strings.dart';
import 'package:single_page_implementation/cubit/user_info/user_info_cubit.dart';
import 'package:single_page_implementation/cubit/user_info/user_info_state.dart';

class CustomRadioSelection extends StatelessWidget {
   const CustomRadioSelection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PersonalInfoCubit, PersonalInfoState>(
      builder: (context, state) {
        final selectedGender = state.selectedGender;
        final List<String> options = [AppStrings.male, AppStrings.female, AppStrings.preferNotToSay];

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: options.map((option) {
            final bool isSelected = selectedGender == option;

            return GestureDetector(
              onTap: () => context.read<PersonalInfoCubit>().selectGender(option),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: AppDimensions.dim25.w, vertical: AppDimensions.dim20.h),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.color584861 : AppColors.color9982A6,
                  borderRadius: BorderRadius.circular(AppDimensions.radius_20),
                  border: Border.all(
                    color: isSelected ? AppColors.colorB889D2 : AppColors.colorC7A2DC,
                    width: isSelected ? AppDimensions.dim2.w : AppDimensions.dim1.w,
                  ),
                ),
                child: Text(
                  option,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
