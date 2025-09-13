import 'package:flutter/material.dart';

import '../../core/helpers/app_text_styles.dart';

class CartRow extends StatelessWidget {
  CartRow(
      {super.key,
        required this.label,
        required this.value,
        this.isgray = false});
  String label;
  String value;
  bool isgray;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: isgray
                  ? AppTextStyles.kTextStyle16Grey
                  : AppTextStyles.kTextStyle16Grey.copyWith(color: Colors.black)),
          Text(value, style: AppTextStyles.kTextStyle16MediumGrey),
        ],
      ),
    );
  }
}