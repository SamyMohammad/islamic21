import 'package:flutter/material.dart';
import 'package:islami_app_sat_c21/core/app_colors.dart';
import 'package:islami_app_sat_c21/core/app_styles.dart';
import 'package:islami_app_sat_c21/data/quran_repository.dart';
import 'package:islami_app_sat_c21/model/sura.dart';

/// Loads the verses of a sura and shows them with [builder].
class VersesLoader extends StatefulWidget {
  final Sura sura;
  final Widget Function(List<String> verses) builder;

  const VersesLoader({super.key, required this.sura, required this.builder});

  @override
  State<VersesLoader> createState() => _VersesLoaderState();
}

class _VersesLoaderState extends State<VersesLoader> {
  // created once, so a rebuild does not load the file again
  late final Future<List<String>> _verses = QuranRepository().loadVerses(
    widget.sura,
  );

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<String>>(
      future: _verses,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Text(
              'This sura is not available yet',
              style: AppStyles.bold20Primary,
            ),
          );
        }
        if (!snapshot.hasData) {
          return Center(
            child: CircularProgressIndicator(color: AppColors.primaryColor),
          );
        }
        return widget.builder(snapshot.data!);
      },
    );
  }
}
