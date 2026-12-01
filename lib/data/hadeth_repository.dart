import 'package:flutter/services.dart';
import 'package:islami_app_sat_c21/model/hadeth.dart';

class HadethRepository {
  final AssetBundle bundle;

  HadethRepository({AssetBundle? bundle}) : bundle = bundle ?? rootBundle;

  // matches assets/files/hadeth/h12.txt and keeps the number
  static final RegExp _fileName = RegExp(r'^assets/files/hadeth/h(\d+)\.txt$');

  Future<List<Hadeth>> loadAll() async {
    AssetManifest manifest = await AssetManifest.loadFromAssetBundle(bundle);
    List<String> paths = manifest
        .listAssets()
        .where((path) => _fileName.hasMatch(path))
        .toList();
    // sort by the number, so h2 comes before h10
    paths.sort((a, b) => _number(a).compareTo(_number(b)));
    List<String> contents = await Future.wait(paths.map(bundle.loadString));
    return contents.map(Hadeth.fromFileContent).toList();
  }

  int _number(String path) => int.parse(_fileName.firstMatch(path)!.group(1)!);
}
