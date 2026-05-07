import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:supabase_test/core/components/custom_button_widgets.dart';
import 'package:supabase_test/core/constants/colors.dart';
import 'package:supabase_test/core/constants/style.dart';
import 'package:supabase_test/data/models/response/store_model.dart';
import 'package:unicons/unicons.dart';

class CardStore extends StatelessWidget {
  final StoreModel store;
  const CardStore({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 16),
      // padding: EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColor.whiteColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            child: CachedNetworkImage(
              width: double.infinity,
              height: 180,
              fadeInDuration: const Duration(microseconds: 1),
              fadeOutDuration: const Duration(microseconds: 1),
              imageUrl: store.profileUrl!,
              useOldImageOnUrlChange: true,
              errorWidget: (context, url, error) => Center(
                child: Text(
                  store.storeName![0],
                  style: AppStyle().whiteTextStyle.copyWith(
                    fontSize: 20,
                    fontWeight: AppStyle.bold,
                  ),
                ),
              ),
              placeholder: (context, url) => Center(
                child: SizedBox(
                  width: 50,
                  height: 50,
                  child: CircularProgressIndicator(color: AppColor.whiteColor),
                ),
              ),
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 16),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              store.storeName ?? 'No Store Name',
              style: AppStyle().blackTextStyle.copyWith(
                fontSize: 18,
                fontWeight: AppStyle.bold,
              ),
            ),
          ),

          const SizedBox(height: 4),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              spacing: 5,
              children: [
                Icon(UniconsLine.store, color: AppColor.greenColor),
                Text(store.storeType ?? '', style: AppStyle().greyTextStyle),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // TextButton(
          //   style: TextButton.styleFrom(
          //     backgroundColor: AppColor.greenColor,
          //     shape: RoundedRectangleBorder(
          //       borderRadius: BorderRadiusGeometry.circular(8),
          //     ),
          //   ),
          //   onPressed: () {},
          //   child: Text(
          //     'Buka',
          //     style: AppStyle().whiteTextStyle.copyWith(
          //       fontWeight: AppStyle.medium,
          //     ),
          //   ),
          // ),
          Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16, bottom: 16),
            child: CustomButtonWidgets(
              title: 'Buka Pos',
              rightIcon: Icon(
                UniconsLine.arrow_right,
                color: AppColor.whiteColor,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
