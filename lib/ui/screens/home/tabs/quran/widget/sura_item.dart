import 'package:flutter/material.dart';
import 'package:islami_app_sat_c21/core/app_assets.dart';
import 'package:islami_app_sat_c21/core/app_size.dart';
import 'package:islami_app_sat_c21/core/app_styles.dart';
import 'package:islami_app_sat_c21/model/sura.dart';

class SuraItem extends StatelessWidget {
  final Sura sura;

  const SuraItem({super.key, required this.sura});

  @override
  Widget build(BuildContext context) {
    var width = context.width;
    var height = context.height;
    return Row(
      spacing: width * 0.06,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Image.asset(AppAssets.vector),
            Text('${sura.number}', style: AppStyles.bold14White),
          ],
        ),
        Column(
          spacing: height * 0.01,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(sura.nameEn, style: AppStyles.bold20White),
            Text('${sura.versesCount}  Verses', style: AppStyles.bold14White),
          ],
        ),
        Spacer(),
        Text(sura.nameAr, style: AppStyles.bold20White),
      ],
    );
  }
}
