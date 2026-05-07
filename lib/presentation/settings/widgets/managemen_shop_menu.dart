import 'package:flutter/material.dart';
import 'package:supabase_test/core/constants/colors.dart';
import 'package:supabase_test/core/constants/style.dart';
import 'package:unicons/unicons.dart';

class SettingsMenu extends StatelessWidget {
  final Function onTap;
  final String imageAsset;
  final String title;
  final String? subtitle;
  const SettingsMenu({super.key, required this.onTap, required this.imageAsset, required this.title, this.subtitle });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(),
      child: Row(
        spacing: 16,
        children: [
          Image.asset(imageAsset, width: 40, height: 40),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppStyle().blackTextStyle.copyWith(
                  fontWeight: AppStyle.semiBold,
                ),
              ),
              subtitle != null ? Text(
                subtitle ?? '',
                style: AppStyle().greyTextStyle.copyWith(fontSize: 12),
              ) : SizedBox(),
            ],
          ),
          Spacer(),
          Icon(UniconsLine.angle_right, color: AppColor.greyColor),
        ],
      ),
    );
  }
}
