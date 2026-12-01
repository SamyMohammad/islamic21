/// Splits the content of a sura file into verses (one verse per line).
List<String> parseVerses(String fileContent) {
  return fileContent
      .split('\n')
      .map((line) => line.trim()) // trim also removes '\r'
      .where((line) => line.isNotEmpty)
      .toList();
}
