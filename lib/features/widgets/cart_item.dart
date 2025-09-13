part of 'package:app_store/screens/button_nav/cart_screen/cart_screen.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../core/helpers/App_assets.dart';
import '../../core/helpers/App_colors.dart';
import '../../core/helpers/app_text_styles.dart';
import 'cartbuttom.dart';

class CartItem extends StatelessWidget {
  CartItem({super.key, required this.amount});
  final String amount;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderFieldColor),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Image.asset(
            AppAssets.tShirt,
            width: 60,
            height: 60,
            fit: BoxFit.cover,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Regular Fit Slogan",
                        style:
                        AppTextStyles.kTextStyle16Grey.copyWith(fontSize: 14)),
                    SvgPicture.asset(
                      AppAssets.trashSvg,
                      height: 20,
                    ),
                  ],
                ),
                Text("Size L",
                    style: AppTextStyles.kTextStyle16Grey.copyWith(fontSize: 12)),
                SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("\$ 1,190",
                        style: AppTextStyles.kTextStyle14MediumWhite
                            .copyWith(color: Colors.black)),
                    Row(
                      children: [
                        CartButton(icon: Icons.remove),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          child: Text(amount, style: TextStyle(fontSize: 16)),
                        ),
                        CartButton(icon: Icons.add),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}