import 'package:islami_app_sat_c21/core/search_text.dart';
import 'package:islami_app_sat_c21/model/quran_resources.dart';
import 'package:islami_app_sat_c21/model/sura.dart';

/// Suras whose English or Arabic name contains [query]. Empty query gives all.
List<Sura> searchSuras(String query) {
  String text = normalizeForSearch(query);
  if (text.isEmpty) return QuranResources.suras;
  return QuranResources.suras.where((sura) {
    return normalizeForSearch(sura.nameEn).contains(text) ||
        normalizeForSearch(sura.nameAr).contains(text);
  }).toList();
}
