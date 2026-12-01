import 'package:flutter/material.dart';
import 'package:islami_app_sat_c21/core/app_assets.dart';
import 'package:islami_app_sat_c21/core/app_colors.dart';
import 'package:islami_app_sat_c21/core/app_size.dart';
import 'package:islami_app_sat_c21/core/app_styles.dart';
import 'package:islami_app_sat_c21/model/sura.dart';
import 'package:islami_app_sat_c21/ui/widgets/verses_loader.dart';

class SuraDetailsScreen1 extends StatelessWidget {
  final Sura sura;

  const SuraDetailsScreen1({super.key, required this.sura});

  // join all verses in one flowing text
  String getSuraText(List<String> verses) {
    String text = '';
    for (int i = 0; i < verses.length; i++) {
      text += '${verses[i]} (${i + 1}) ';
    }
    return text;
  }

  @override
  Widget build(BuildContext context) {
    var width = context.width;
    var height = context.height;
    return Scaffold(
      backgroundColor: AppColors.blackColor,
      appBar: AppBar(title: Text(sura.nameEn, style: AppStyles.bold20Primary)),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(AppAssets.detailsBg)),
        ),
        child: Column(
          spacing: height * 0.06,
          children: [
            Text(sura.nameAr, style: AppStyles.bold24Primary),
            Expanded(
              child: VersesLoader(
                sura: sura,
                builder: (verses) => SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                  child: Text(
                    getSuraText(verses),
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.rtl,
                    style: AppStyles.bold20Primary,
                  ),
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
