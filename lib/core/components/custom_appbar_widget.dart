import 'package:flutter/material.dart';
import 'package:supabase_test/core/constants/colors.dart';
import 'package:supabase_test/core/constants/style.dart';
import 'package:unicons/unicons.dart';

class CustomAppbarWidget extends StatelessWidget  implements PreferredSizeWidget {
  final String? title;
  const CustomAppbarWidget({super.key, this.title});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: AppColor.whiteColor,
      leading: Icon(UniconsLine.arrow_left),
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
