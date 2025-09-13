import 'package:men_store/core/helpers/App_assets.dart';
import 'package:men_store/core/helpers/App_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/helpers/app_text_styles.dart';
import '../auth/view.dart';

class LogOutSheet {
  static void show(BuildContext context) {
    showDialog(
        context: context,
        builder: (context) {
          return Dialog(
            backgroundColor: AppColors.scaffoldBackGroundColor,
            // shape:
            //     BeveledRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: SizedBox(
              height: MediaQuery.of(context).size.height * 0.4,
              width: 340,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 10,
                children: [
                  SvgPicture.asset(AppAssets.warning),
                  Text(
                    "Logout?",
                    style: AppTextStyles.kTextStyle16Grey,
                  ),
                  Text(
                    "Are you sure you want to logout?",
                    style: AppTextStyles.kTextStyle16Grey,
                  ),
                  ElevatedButton(
                      onPressed: () {
                        CashHelper.deleteToken();
                        Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (context) => LoginScreen()));
                      },
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        fixedSize: Size(270, 50),
                        backgroundColor: Colors.red,
                      ),
                      child: Text(
                        "Yes,Logout",
                        style: AppTextStyles.kTextStyle14MediumWhite,
                      )),
                  OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          side: BorderSide(color: AppColors.borderFieldColor),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        fixedSize: Size(270, 50),
                        backgroundColor: AppColors.scaffoldBackGroundColor,
                      ),
                      child: Text(
                        "No,Cancel",
                        style:AppTextStyles. kTextStyle14MediumWhite,
                      ))
                ],
              ),
            ),
          );
        });
  }
}