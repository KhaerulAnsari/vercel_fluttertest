import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:supabase_test/core/constants/colors.dart';
import 'package:supabase_test/core/constants/style.dart';
import 'package:supabase_test/data/models/response/product_model.dart';

class CardProductCrud extends StatelessWidget {
  final ProductModel product;
  const CardProductCrud({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          children: [
            Text(
              product.productName ?? '',
              style: AppStyle().blackTextStyle.copyWith(
                fontSize: 16,
                fontWeight: AppStyle.semiBold,
              ),
            ),
            Row(
              spacing: 10,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Color(0xFF41A461).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    'Stok ${product.stock ?? 0} pcs',
                    style: AppStyle().normalTextStyle.copyWith(
                      fontSize: 12,
                      fontWeight: AppStyle.medium,
                      color: AppColor.greenColor,
                    ),
                  ),
                ),

                Text(
                  'Kategoi : ${product.productType ?? ''}',
                  style: AppStyle().greyTextStyle.copyWith(
                    fontSize: 12,
                    fontWeight: AppStyle.regular,
                  ),
                ),
              ],
            ),
          ],
        ),

        Column(
          children: [
            Text(
              NumberFormat.currency(
                locale: 'id_ID',
                symbol: 'Rp. ',
              ).format(product.price),
              style: AppStyle().greenTextStyle.copyWith(
                fontSize: 16,
                fontWeight: AppStyle.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
