class Hadeth {
  final String title;
  final String content;

  Hadeth({required this.title, required this.content});

  /// First non-empty line is the title, the rest is the content.
  factory Hadeth.fromFileContent(String fileContent) {
    List<String> lines = fileContent
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();
    if (lines.isEmpty) return Hadeth(title: '', content: '');
    return Hadeth(title: lines.first, content: lines.skip(1).join('\n'));
  }
}
