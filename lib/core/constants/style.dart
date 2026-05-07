import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_test/core/constants/colors.dart';

class AppStyle {
  double defaultMargin = 24.0;

  TextStyle normalTextStyle = GoogleFonts.poppins();

  TextStyle blackTextStyle = GoogleFonts.poppins(color: AppColor.blackColor);

  TextStyle whiteTextStyle = GoogleFonts.poppins(color: AppColor.whiteColor);

  TextStyle greyTextStyle = GoogleFonts.poppins(
    color: AppColor.blackColor.withValues(alpha: 0.4),
  );

  TextStyle greenTextStyle = GoogleFonts.poppins(color: AppColor.greenColor);

  TextStyle whiteColor = GoogleFonts.poppins(color: AppColor.whiteColor);

  static FontWeight bold = FontWeight.bold;
  static FontWeight semiBold = FontWeight.w600;
  static FontWeight medium = FontWeight.w500;
  static FontWeight regular = FontWeight.w400;
  static FontWeight light = FontWeight.w300;
}
