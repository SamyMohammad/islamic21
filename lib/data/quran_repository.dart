import 'package:flutter/services.dart';
import 'package:islami_app_sat_c21/model/sura.dart';
import 'package:islami_app_sat_c21/model/verses.dart';

class QuranRepository {
  final AssetBundle bundle;

  QuranRepository({AssetBundle? bundle}) : bundle = bundle ?? rootBundle;

  /// Throws if the file of this sura is not in the assets.
  Future<List<String>> loadVerses(Sura sura) async {
    String content = await bundle.loadString(
      'assets/files/quran/${sura.number}.txt',
    );
    return parseVerses(content);
  }
}
