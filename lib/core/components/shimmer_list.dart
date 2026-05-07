import 'package:flutter/material.dart';
import 'package:supabase_test/core/constants/colors.dart';

class ShimmerList extends StatelessWidget {
  const ShimmerList({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 16,),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColor.greyColor.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: AppColor.greyColor.withValues(alpha: 0.7),
          ),
          SizedBox(width: 12),
          Column(
            spacing: 6,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppColor.greyColor.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(4),
                ),
                width: 120,
                height: 12,
              ),
              Container(
                width: 160,
                height: 12,
                decoration: BoxDecoration(
                  color: AppColor.greyColor.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
