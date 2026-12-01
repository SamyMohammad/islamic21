import 'package:flutter/material.dart';
import 'package:islami_app_sat_c21/core/app_colors.dart';
import 'package:islami_app_sat_c21/core/app_routes.dart';
import 'package:islami_app_sat_c21/core/app_size.dart';
import 'package:islami_app_sat_c21/core/app_styles.dart';
import 'package:islami_app_sat_c21/model/sura.dart';
import 'package:islami_app_sat_c21/ui/screens/home/tabs/quran/widget/sura_item.dart';

/// The suras as a sliver, so the whole tab scrolls as one list.
class SuraSliverList extends StatelessWidget {
  final List<Sura> suras;

  const SuraSliverList({super.key, required this.suras});

  @override
  Widget build(BuildContext context) {
    var width = context.width;
    var height = context.height;
    if (suras.isEmpty) {
      return SliverToBoxAdapter(
        child: Center(
          child: Text('No sura found', style: AppStyles.bold20White),
        ),
      );
    }
    return SliverList.separated(
      itemCount: suras.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () {
            Navigator.of(context).pushNamed(
              AppRoutes.suraDetails1RouteName,
              arguments: suras[index],
            );
          },
          child: SuraItem(sura: suras[index]),
        );
      },
      separatorBuilder: (context, index) {
        return Divider(
          color: AppColors.whiteColor,
          thickness: 2,
          height: height * 0.04,
          indent: width * 0.06,
          endIndent: width * 0.06,
        );
      },
    );
  }
}
