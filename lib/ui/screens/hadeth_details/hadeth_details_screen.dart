import 'package:flutter/material.dart';
import 'package:islami_app_sat_c21/core/app_assets.dart';
import 'package:islami_app_sat_c21/core/app_colors.dart';
import 'package:islami_app_sat_c21/core/app_size.dart';
import 'package:islami_app_sat_c21/core/app_styles.dart';
import 'package:islami_app_sat_c21/model/hadeth.dart';

class HadethDetailsScreen extends StatelessWidget {
  final Hadeth hadeth;

  const HadethDetailsScreen({super.key, required this.hadeth});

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
                  hadeth.title,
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
                hadeth.content,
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
