import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:supabase_test/core/constants/colors.dart';
import 'package:supabase_test/core/constants/routes.dart';
import 'package:supabase_test/core/constants/style.dart';
import 'package:supabase_test/data/models/response/store_model.dart';
import 'package:unicons/unicons.dart';

class CardStore extends StatelessWidget {
  final StoreModel store;
  final String? uuid;
  final Function? deleteButton;
  const CardStore({
    super.key,
    required this.store,
    this.uuid,
    this.deleteButton,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColor.whiteColor,
        border: Border.all(color: Color(0xFFF3F4F6)),
        borderRadius: BorderRadius.circular(12),
      ),

      child: Row(
        spacing: 12,
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: AppColor.greyColor.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                width: double.infinity,
                height: double.infinity,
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
                    child: CircularProgressIndicator(
                      color: AppColor.whiteColor,
                    ),
                  ),
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  store.storeName!,
                  style: AppStyle().blackTextStyle.copyWith(
                    fontSize: 16,
                    fontWeight: AppStyle.semiBold,
                  ),
                ),
                Row(
                  spacing: 4,
                  children: [
                    Icon(
                      UniconsLine.location_point,
                      color: AppColor.greyColor,
                      size: 18,
                    ),

                    Expanded(
                      child: Text(
                        store.storeAddress!,
                        style: AppStyle().greyTextStyle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            spacing: 6,
            children: [
              GestureDetector(
                onTap: () {
                  RenderBox box = context.findRenderObject() as RenderBox;
                  Offset position = box.localToGlobal(Offset.zero);
                  showMenu(
                    context: context,
                    position: RelativeRect.fromLTRB(
                      position.dx + box.size.width,
                      position.dy + 12,
                      position.dx,
                      position.dy,
                    ),
                    color: AppColor.whiteColor,
                    elevation: 4.0,
                    items: [
                      PopupMenuItem<String>(
                        value: 'edit',
                        child: Row(
                          children: [
                            Icon(
                              UniconsLine.pen,
                              color: AppColor.greenColor,
                              size: 20,
                            ),
                            const SizedBox(width: 10),
                            Text('Edit', style: AppStyle().greyTextStyle),
                          ],
                        ),
                        onTap: () async {
                          Navigator.pushNamed(
                            context,
                            AppRoute.addShopScreen,
                            arguments: store,
                          );
                        },
                      ),
                      PopupMenuItem<String>(
                        value: 'delete',
                        child: Row(
                          children: [
                            const Icon(
                              UniconsLine.trash_alt,
                              color: Colors.red,
                              size: 20,
                            ),
                            const SizedBox(width: 10),
                            Text('Delete', style: AppStyle().greyTextStyle),
                          ],
                        ),
                        onTap: () {
                          if (deleteButton != null) {
                            deleteButton!();
                          }
                        },
                      ),
                    ],
                  );
                },
                child: Icon(
                  UniconsLine.ellipsis_v,
                  color: AppColor.greyColor,
                  size: 20,
                ),
              ),

              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    AppRoute.addShopScreen,
                    arguments: store,
                  );
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColor.greenColor,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Center(
                    child: Text('Buka', style: AppStyle().whiteTextStyle),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
