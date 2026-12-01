import 'package:flutter_test/flutter_test.dart';
import 'package:islami_app_sat_c21/model/hadeth.dart';
import 'package:islami_app_sat_c21/model/verses.dart';

void main() {
  group('parseVerses', () {
    test('splits one verse per line', () {
      expect(parseVerses('a\nb\nc'), ['a', 'b', 'c']);
    });

    test('handles CRLF line endings', () {
      expect(parseVerses('a\r\nb\r\n'), ['a', 'b']);
    });

    test('drops empty lines', () {
      expect(parseVerses('a\n\n  \nb\n\n'), ['a', 'b']);
    });

    test('empty file gives empty list', () {
      expect(parseVerses(''), isEmpty);
    });
  });

  group('Hadeth.fromFileContent', () {
    test('first line is title, rest is content', () {
      var hadeth = Hadeth.fromFileContent('title\nline1\nline2');
      expect(hadeth.title, 'title');
      expect(hadeth.content, 'line1\nline2');
    });

    test('handles CRLF and empty trailing lines', () {
      var hadeth = Hadeth.fromFileContent('title\r\nline1\r\n\r\n\r\n');
      expect(hadeth.title, 'title');
      expect(hadeth.content, 'line1');
    });

    test('single line hadeth has empty content', () {
      var hadeth = Hadeth.fromFileContent('only title\n');
      expect(hadeth.title, 'only title');
      expect(hadeth.content, '');
    });

    test('skips leading empty lines', () {
      expect(Hadeth.fromFileContent('\n\ntitle\nbody').title, 'title');
    });
  });
}
