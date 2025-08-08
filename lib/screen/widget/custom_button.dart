import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
        final isEnabled = enableCondition?.call(state) ?? true;

        return SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: isEnabled ? onPressed : null,
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: AppDimensions.dim114),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimensions.radius_15),
              ),
              backgroundColor: isEnabled ? AppColors.colorB889D2 : Colors.grey,
              foregroundColor: AppColors.colorFFFFFF,
            ),
            child: Text(
              label,
              style: TextStyle(
              color: AppColors.colorFFFFFF,
              fontSize: AppFontStyles.fontSize16, 
              fontVariations: [AppFontStyles.semiBoldFontVariation]),
            ),
          ),
        );
      },
    );
  }
}
