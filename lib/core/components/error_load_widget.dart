import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:supabase_test/core/assets/assets.gen.dart';
import 'package:supabase_test/core/constants/colors.dart';
import 'package:supabase_test/core/constants/style.dart';

class ErrorLoadWidget extends StatelessWidget {
  final String title;
  final String message;
  final Widget button;
  final double? heightIcon;
  final double? sizeTitle;
  final double? padding;
  const ErrorLoadWidget({
    super.key,
    required this.title,
    required this.message,
    required this.button,
    this.heightIcon,
    this.sizeTitle,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(padding ?? 30),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: AppColor.whiteColor,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(Assets.icons.icErrorLoad.path, height: heightIcon ?? 200),
          Text(
            title,
            style: AppStyle().blackTextStyle.copyWith(
              fontSize: sizeTitle ?? 20,
              fontWeight: AppStyle.bold,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16),
          Text(
            message,
            style: AppStyle().greyTextStyle.copyWith(),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),
          button,
        ],
      ),
    );
  }
}
