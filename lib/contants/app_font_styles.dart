import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppFontStyles {
  static String urbanistFontFamily = 'Urbanist';
  static String fontWeightVariationKey = 'wght';

  static double fontSize10 = 10.sp;
  static double fontSize12 = 12.sp;
  static double fontSize14 = 14.sp;
  static double fontSize16 = 16.sp;
  static double fontSize18 = 18.sp;
  static double fontSize20 = 20.sp;
  static double fontSize22 = 22.sp;
  static double fontSize24 = 24.sp;
  static double fontSize26 = 26.sp;
  static double fontSize28 = 28.sp;
  static double fontWeightExtraBold = 800;
  static double fontWeightBold = 700;
  static double fontWeightSemiBold = 600;
  static double fontWeightMedium = 500;
  static double fontWeightRegular = 400;
  static double fontWeightLight = 300;
  static double fontWeightExtraLight = 200;

  static FontVariation extraBoldFontVariation =
      FontVariation(fontWeightVariationKey, fontWeightExtraBold);
  static FontVariation boldFontVariation =
      FontVariation(fontWeightVariationKey, fontWeightBold);
  static FontVariation semiBoldFontVariation =
      FontVariation(fontWeightVariationKey, fontWeightSemiBold);
  static FontVariation mediumFontVariation =
      FontVariation(fontWeightVariationKey, fontWeightMedium);
  static FontVariation regularFontVariation =
      FontVariation(fontWeightVariationKey, fontWeightRegular);
  static FontVariation lightFontVariation =
      FontVariation(fontWeightVariationKey, fontWeightLight);
  static FontVariation extraLightFontVariation =
      FontVariation(fontWeightVariationKey, fontWeightExtraLight);
}