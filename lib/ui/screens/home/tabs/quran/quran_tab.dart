import 'package:flutter/material.dart';
import 'package:islami_app_sat_c21/core/app_size.dart';
import 'package:islami_app_sat_c21/core/app_styles.dart';
import 'package:islami_app_sat_c21/model/sura_search.dart';
import 'package:islami_app_sat_c21/ui/screens/home/tabs/quran/widget/most_recent_widget.dart';
import 'package:islami_app_sat_c21/ui/screens/home/tabs/quran/widget/search_widget.dart';
import 'package:islami_app_sat_c21/ui/screens/home/tabs/quran/widget/sura_sliver_list.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  // the text of the search box (only this screen needs it)
  String query = '';

  @override
  Widget build(BuildContext context) {
    var width = context.width;
    var height = context.height;
    bool isSearching = query.trim().isNotEmpty;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              spacing: height * 0.02,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SearchWidget(
                  onChanged: (text) {
                    query = text;
                    setState(() {});
                  },
                ),
                if (!isSearching) MostRecentWidget(),
                Text('Sura List', style: AppStyles.bold16White),
              ],
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.only(top: height * 0.01),
            sliver: SuraSliverList(suras: searchSuras(query)),
          ),
        ],
      ),
    );
  }
}
