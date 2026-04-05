import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:supabase_test/core/constants/style.dart';

class InfoDialog extends StatelessWidget {
  final String imageUrl;
  final String title;
  final String subtitle;
  final Widget button;
  const InfoDialog({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    required this.button,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetAnimationDuration: const Duration(milliseconds: 2000),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(imageUrl, height: 80),
            SizedBox(height: 24),
            Text(
              title,
              style: AppStyle().blackTextStyle.copyWith(
                fontWeight: AppStyle.bold,
                fontSize: 18,
              ),
            ),
            SizedBox(height: 12),
            Text(
              subtitle,
              style: AppStyle().greyTextStyle.copyWith(),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            button,
          ],
        ),
      ),
    );
  }
}
