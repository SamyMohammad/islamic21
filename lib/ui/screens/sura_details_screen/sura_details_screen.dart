import 'package:flutter/material.dart';
import 'package:islami_app_sat_c21/core/app_assets.dart';
import 'package:islami_app_sat_c21/core/app_colors.dart';
import 'package:islami_app_sat_c21/core/app_size.dart';
import 'package:islami_app_sat_c21/core/app_styles.dart';
import 'package:islami_app_sat_c21/model/quran_resources.dart';

class SuraDetailsScreen extends StatelessWidget {
  const SuraDetailsScreen({super.key});

  // static sample verses, real text comes later
  static const List<String> verses = [
    'نص الآية يظهر هنا',
    'نص الآية يظهر هنا',
    'نص الآية يظهر هنا',
    'نص الآية يظهر هنا',
    'نص الآية يظهر هنا',
    'نص الآية يظهر هنا',
    'نص الآية يظهر هنا',
  ];

  @override
  Widget build(BuildContext context) {
    int index = ModalRoute.of(context)?.settings.arguments as int;
    var width = context.width;
    var height = context.height;
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      appBar: AppBar(
        title: Text(
          QuranResources.englishQuranSuraList[index],
          style: AppStyles.bold20Primary,
        ),
      ),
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
              Text(
                QuranResources.arabicQuranSuraList[index],
                style: AppStyles.bold24Primary,
              ),
            ],
          ),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: width * 0.05),
              itemCount: verses.length,
              separatorBuilder: (context, i) =>
                  SizedBox(height: height * 0.015),
              itemBuilder: (context, i) => Container(
                padding: EdgeInsets.all(width * 0.04),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.primaryColor, width: 2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  '${verses[i]} [${i + 1}]',
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                  style: AppStyles.bold20Primary,
                ),
              ),
            ),
          ),
          Image.asset(AppAssets.mosqueImage),
        ],
      ),
    );
  }
}
