import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:single_page_implementation/contants/app_colors.dart';
import 'package:single_page_implementation/contants/app_dimensions.dart';
import 'package:single_page_implementation/contants/app_font_styles.dart';

/// A reusable button that listens to any Cubit or Bloc and can enable/disable itself based on state.
class CustomCubitButton<B extends StateStreamable<T>, T> extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool Function(T state)? enableCondition;

  const CustomCubitButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.enableCondition,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<B, T>(
      builder: (context, state) {
        final isEnabled = enableCondition == null || enableCondition!(state);

        return SizedBox(
          width: double.infinity,
          child: Container(
            padding: EdgeInsets.symmetric(vertical: AppDimensions.dim5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppDimensions.radius_50),
              color: AppColors.transparent,
              boxShadow: [
                BoxShadow(
                  color: AppColors.color40000000,
                  blurRadius: AppDimensions.radius_10,
                  offset: Offset(2, 3.r),
                ),
              ]
            ),
            child: ElevatedButton(
              onPressed: isEnabled ? onPressed : null,
              style: ButtonStyle(
                padding: MaterialStateProperty.all(
                  EdgeInsets.symmetric(vertical: AppDimensions.dim15),
                ),
                backgroundColor: MaterialStateProperty.all(
                  AppColors.colorB889D2, // ✅ Your custom purple color
                ),
                shape: MaterialStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppDimensions.radius_50),
                  ),
                ),
                elevation: MaterialStateProperty.all(0),
                //shadowColor: MaterialStateProperty.all(AppColors.color40000000), // optional: flat look
              ),
              child: Text(
                label,
                style: TextStyle(
                  color: AppColors.colorFFFFFF,
                  fontSize: AppFontStyles.fontSize16,
                  fontVariations: [AppFontStyles.semiBoldFontVariation],
                  shadows: [
                    Shadow(
                      offset: Offset(0, 1),
                      blurRadius: 2,
                      color: Colors.black26,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );

      },
    );
  }
}
