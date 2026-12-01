import 'package:flutter/material.dart';
import 'package:islami_app_sat_c21/core/app_assets.dart';
import 'package:islami_app_sat_c21/core/app_colors.dart';
import 'package:islami_app_sat_c21/core/app_size.dart';
import 'package:islami_app_sat_c21/core/app_styles.dart';
import 'package:islami_app_sat_c21/ui/screens/home/tabs/hadeth/hadeth_tab.dart';

class HadethDetailsScreen extends StatelessWidget {
  const HadethDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var width = context.width;
    var height = context.height;
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      appBar: AppBar(title: Text('Hadeth', style: AppStyles.bold20Primary)),
      body: Column(
        spacing: height * 0.02,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset(AppAssets.leftCorner),
                    Image.asset(AppAssets.rightCorner),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.2),
                child: Text(
                  HadethTab.title,
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                  style: AppStyles.bold24Primary,
                ),
              ),
            ],
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: width * 0.05),
              child: Text(
                HadethTab.content,
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                style: AppStyles.bold20Primary,
              ),
            ),
          ),
          Image.asset(AppAssets.mosqueImage),
        ],
      ),
    );
  }
}
