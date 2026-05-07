import 'package:flutter/material.dart';
import 'package:supabase_test/core/constants/colors.dart';
import 'package:supabase_test/core/constants/style.dart';

class CustomButtonWidgets extends StatelessWidget {
  final String title;
  final Function? onPressed;
  final bool isLoading;
  final bool isBorder;
  final Color? bgButtonColor;
  final double? width;
  final double? height;
  final double? radius;
  final Color? colorBorder;
  final Widget? leftIcon;
  final Widget? rightIcon;
  final Color? colorLoading;
  const CustomButtonWidgets({
    super.key,
    required this.title,
     this.onPressed,
    this.isLoading = false,
    this.isBorder = false,
    this.bgButtonColor,
    this.width,
    this.height,
    this.radius,
    this.colorBorder,
    this.leftIcon,
    this.rightIcon,
    this.colorLoading,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? 45,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: isBorder
              ? Colors.transparent
              : bgButtonColor ?? AppColor.greenColor,
          side: isBorder
              ? BorderSide(color: colorBorder ?? AppColor.greenColor, width: 1)
              : BorderSide.none,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius ?? 8),
          ),
        ),
        onPressed: () {
          if(onPressed != null) {
            onPressed!();
          }
          // onPressed();
        },
        child: isLoading
            ? Center(
                child: SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(color: colorLoading ?? AppColor.whiteColor),
                ),
              )
            : Row(
              mainAxisAlignment: MainAxisAlignment.center,
                spacing: 8,
                children: [
                  leftIcon ?? SizedBox(),

                  Text(
                    title,
                    style: AppStyle().normalTextStyle.copyWith(
                      color: isBorder
                          ? AppColor.blackColor
                          : AppColor.whiteColor,
                      fontSize: 14,
                      fontWeight: AppStyle.medium,
                    ),
                  ),

                  rightIcon ?? SizedBox(),
                ],
              ),
      ),
    );
  }
}
