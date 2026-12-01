import 'package:flutter_test/flutter_test.dart';
import 'package:islami_app_sat_c21/core/search_text.dart';
import 'package:islami_app_sat_c21/model/sura_search.dart';

void main() {
  group('normalizeForSearch', () {
    test('trims and lowercases', () {
      expect(normalizeForSearch('  FAT '), 'fat');
    });

    test('removes diacritics', () {
      expect(normalizeForSearch('النّور'), normalizeForSearch('النور'));
    });

    test('removes tatweel', () {
      expect(normalizeForSearch('الفـاتحة'), normalizeForSearch('الفاتحة'));
    });

    test('maps alef forms to plain alef', () {
      expect(normalizeForSearch('أإآٱ'), 'اااا');
    });

    test('maps alef maksura to yaa and taa marbuta to haa', () {
      expect(normalizeForSearch('ى'), 'ي');
      expect(normalizeForSearch('ة'), 'ه');
    });

    test('removes spaces, dashes and apostrophes', () {
      expect(normalizeForSearch("Al-Fa'tiha x"), 'alfatihax');
    });
  });

  group('searchSuras', () {
    test('FAT finds Al-Fatiha', () {
      var names = searchSuras('FAT').map((s) => s.nameEn);
      expect(names, contains('Al-Fatiha'));
    });

    test('الفاتحة matches the stored الفاتحه', () {
      var result = searchSuras('الفاتحة');
      expect(result.map((s) => s.number), contains(1));
    });

    test('النور matches the stored النّور', () {
      expect(searchSuras('النور').map((s) => s.nameEn), contains('An-Nur'));
    });

    test('الانبياء matches الأنبياء', () {
      expect(
        searchSuras('الانبياء').map((s) => s.nameEn),
        contains('Al-Anbiya'),
      );
    });

    test('al fatiha matches', () {
      expect(
        searchSuras('al fatiha').map((s) => s.nameEn),
        contains('Al-Fatiha'),
      );
    });

    test('blank query gives all 114 suras', () {
      expect(searchSuras('').length, 114);
      expect(searchSuras('   ').length, 114);
    });

    test('no match gives empty list', () {
      expect(searchSuras('zzzz'), isEmpty);
    });
  });
}
