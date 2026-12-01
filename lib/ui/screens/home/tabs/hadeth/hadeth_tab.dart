import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:islami_app_sat_c21/core/app_colors.dart';
import 'package:islami_app_sat_c21/core/app_routes.dart';
import 'package:islami_app_sat_c21/core/app_styles.dart';
import 'package:islami_app_sat_c21/data/hadeth_repository.dart';
import 'package:islami_app_sat_c21/model/hadeth.dart';
import 'package:islami_app_sat_c21/ui/screens/home/tabs/hadeth/widget/hadeth_card.dart';

class HadethTab extends StatefulWidget {
  const HadethTab({super.key});

  @override
  State<HadethTab> createState() => _HadethTabState();
}

class _HadethTabState extends State<HadethTab> {
  late final Future<List<Hadeth>> _ahadeth;

  @override
  void initState() {
    super.initState();
    _ahadeth = HadethRepository().loadAll();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Hadeth>>(
      future: _ahadeth,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _message('Could not load ahadeth');
        }
        if (!snapshot.hasData) {
          return Center(
            child: CircularProgressIndicator(color: AppColors.primaryColor),
          );
        }
        List<Hadeth> list = snapshot.data!;
        if (list.isEmpty) {
          return _message('No ahadeth found');
        }
        return CarouselSlider.builder(
          itemCount: list.length,
          itemBuilder: (context, index, realIndex) => HadethCard(
            title: list[index].title,
            content: list[index].content,
            onTap: () {
              Navigator.pushNamed(
                context,
                AppRoutes.hadethDetailsRouteName,
                arguments: list[index],
              );
            },
          ),
          options: CarouselOptions(
            height: double.infinity,
            viewportFraction: 0.8,
            enlargeCenterPage: true,
            enlargeFactor: 0.3,
            enableInfiniteScroll: list.length > 1,
          ),
        );
      },
    );
  }

  Widget _message(String text) {
    return Center(child: Text(text, style: AppStyles.bold20White));
  }
}
