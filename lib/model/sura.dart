class Sura {
  final int index;
  final String nameEn;
  final String nameAr;
  final int versesCount;

  const Sura({
    required this.index,
    required this.nameEn,
    required this.nameAr,
    required this.versesCount,
  });

  // the file name of the sura is its number: 1.txt, 2.txt ...
  int get number => index + 1;
}
