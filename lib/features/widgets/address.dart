import 'package:men_store/core/helpers/App_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../core/helpers/App_colors.dart';
import '../../core/helpers/app_text_styles.dart';


class AddressContainer extends StatelessWidget {
  AddressContainer({super.key, required this.title, required this.subtitle});
  Widget title;
  String subtitle;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderFieldColor),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: SvgPicture.asset(AppAssets. homeSvg),
        title: title,
        subtitle: Text(
          subtitle,
          style: AppTextStyles.kTextStyle16UnderLineMediumBlack,
        ),
      ),
    );
  }
}