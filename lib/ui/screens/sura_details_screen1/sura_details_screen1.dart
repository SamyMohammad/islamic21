import 'package:flutter/material.dart';
import 'package:islami_app_sat_c21/core/app_assets.dart';
import 'package:islami_app_sat_c21/core/app_colors.dart';
import 'package:islami_app_sat_c21/core/app_size.dart';
import 'package:islami_app_sat_c21/core/app_styles.dart';
import 'package:islami_app_sat_c21/model/quran_resources.dart';

class SuraDetailsScreen1 extends StatelessWidget {
  const SuraDetailsScreen1({super.key});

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

  // join all verses in one flowing text
  String getSuraText() {
    String text = '';
    for (int i = 0; i < verses.length; i++) {
      text += '${verses[i]} (${i + 1}) ';
    }
    return text;
  }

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
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(AppAssets.detailsBg)),
        ),
        child: Column(
          spacing: height * 0.06,
          children: [
            Text(
              QuranResources.arabicQuranSuraList[index],
              style: AppStyles.bold24Primary,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                child: Text(
                  getSuraText(),
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                  style: AppStyles.bold20Primary,
                ),
              ),
            ),
            SizedBox(height: height * 0.06),
          ],
        ),
      ),
    );
  }
}
