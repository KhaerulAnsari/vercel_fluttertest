import 'package:flutter/material.dart';
import 'package:supabase_test/core/constants/colors.dart';
import 'package:supabase_test/core/constants/style.dart';
import 'package:unicons/unicons.dart';

class CustomAppbarWidget extends StatelessWidget
    implements PreferredSizeWidget {
  final String? title;
  final bool isLeading;
  const CustomAppbarWidget({super.key, this.title, this.isLeading = true});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: AppColor.whiteColor,
      leading: isLeading
          ? IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(UniconsLine.arrow_left),
            )
          : SizedBox(),
      centerTitle: true,
      title: title != null
          ? Text(
              title ?? '',
              style: AppStyle().normalTextStyle.copyWith(
                fontSize: 18,
                fontWeight: AppStyle.bold,
              ),
            )
          : null,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
