/// Makes text easy to compare, so the search ignores small spelling differences.
String normalizeForSearch(String text) {
  return text
      .trim()
      .toLowerCase()
      // diacritics (U+064B to U+0652, U+0670) and tatweel (U+0640)
      .replaceAll(RegExp(r'[\u064B-\u0652\u0670\u0640]'), '')
      // all alef forms become a plain alef
      .replaceAll(RegExp(r'[أإآٱ]'), 'ا')
      .replaceAll('ى', 'ي') // alef maksura -> yaa
      .replaceAll('ة', 'ه') // taa marbuta -> haa
      // keep only letters and digits (removes spaces, '-' and quotes)
      .replaceAll(RegExp(r'[^\p{L}\p{N}]', unicode: true), '');
}
