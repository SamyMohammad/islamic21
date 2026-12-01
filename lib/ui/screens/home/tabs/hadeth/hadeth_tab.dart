import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:islami_app_sat_c21/core/app_routes.dart';
import 'package:islami_app_sat_c21/ui/screens/home/tabs/hadeth/widget/hadeth_card.dart';

class HadethTab extends StatelessWidget {
  const HadethTab({super.key});

  // same neutral text for every card for now
  static const String title = 'عنوان الحديث';
  static const String content =
      'نص الحديث يظهر هنا نص الحديث يظهر هنا نص الحديث يظهر هنا '
      'نص الحديث يظهر هنا نص الحديث يظهر هنا نص الحديث يظهر هنا';

  @override
  Widget build(BuildContext context) {
    return CarouselSlider.builder(
      itemCount: 5,
      itemBuilder: (context, index, realIndex) => HadethCard(
        title: title,
        content: content,
        onTap: () {
          Navigator.pushNamed(context, AppRoutes.hadethDetailsRouteName);
        },
      ),
      options: CarouselOptions(
        height: double.infinity,
        viewportFraction: 0.8,
        enlargeCenterPage: true,
        enlargeFactor: 0.3,
        enableInfiniteScroll: true,
      ),
    );
  }
}
