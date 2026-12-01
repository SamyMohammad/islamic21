import 'package:flutter/material.dart';
import 'package:islami_app_sat_c21/core/app_colors.dart';
import 'package:islami_app_sat_c21/core/app_size.dart';
import 'package:islami_app_sat_c21/core/app_styles.dart';

class HadethCard extends StatelessWidget {
  final String title;
  final String content;
  final VoidCallback onTap;

  const HadethCard({
    super.key,
    required this.title,
    required this.content,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: context.width * 0.01),
        padding: EdgeInsets.all(context.width * 0.05),
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          spacing: context.height * 0.02,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
              style: AppStyles.bold24Black,
            ),
            Expanded(
              child: Text(
                content,
                overflow: TextOverflow.fade,
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                style: AppStyles.bold14Black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
