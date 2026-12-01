import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:islami_app_sat_c21/data/hadeth_repository.dart';
import 'package:islami_app_sat_c21/data/quran_repository.dart';
import 'package:islami_app_sat_c21/model/quran_resources.dart';

/// A tiny asset bundle with the files we give it.
class FakeBundle extends CachingAssetBundle {
  final Map<String, String> files;

  FakeBundle(this.files);

  @override
  Future<ByteData> load(String key) async {
    if (key == 'AssetManifest.bin') {
      // the manifest maps every asset path to its variants
      var manifest = {for (var path in files.keys) path: <Object>[]};
      return const StandardMessageCodec().encodeMessage(manifest)!;
    }
    if (!files.containsKey(key)) throw FlutterError('Unable to load $key');
    return ByteData.sublistView(Uint8List.fromList(utf8.encode(files[key]!)));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('HadethRepository.loadAll', () {
    test('sorts by number: h2 before h10', () async {
      var bundle = FakeBundle({
        'assets/files/hadeth/h10.txt': 'ten\nbody',
        'assets/files/hadeth/h2.txt': 'two\nbody',
        'assets/files/hadeth/h1.txt': 'one\nbody',
        'assets/files/hadeth/notes.txt': 'ignored',
        'assets/files/quran/1.txt': 'ignored',
      });
      var list = await HadethRepository(bundle: bundle).loadAll();
      expect(list.map((h) => h.title), ['one', 'two', 'ten']);
    });

    test('no hadeth files gives an empty list', () async {
      var list = await HadethRepository(bundle: FakeBundle({})).loadAll();
      expect(list, isEmpty);
    });

    test('loads the real h1.txt from the app assets', () async {
      var list = await HadethRepository().loadAll();
      expect(list, isNotEmpty);
      expect(list.first.title, isNotEmpty);
    });
  });

  group('QuranRepository.loadVerses', () {
    test('loads 1.txt with 7 verses', () async {
      var verses = await QuranRepository().loadVerses(QuranResources.suras[0]);
      expect(verses.length, 7);
    });

    test('a missing sura file throws', () async {
      expect(
        QuranRepository().loadVerses(QuranResources.suras[1]),
        throwsA(anything),
      );
    });
  });
}
