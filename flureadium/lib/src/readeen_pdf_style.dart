import 'dart:ui';

/// Readeen: page direction and theme tint for the PDF reader.
///
/// [paper] and [ink] repaint the pages: white paper becomes [paper] and black
/// ink becomes [ink]. Leave both null for untouched pages.
class ReadeenPdfStyle {
  const ReadeenPdfStyle({this.rtl = false, this.paper, this.ink});

  /// Pages run right to left (Arabic and other right-to-left books).
  final bool rtl;
  final Color? paper;
  final Color? ink;

  /// String values only: Android reads PDF preferences as a string map.
  Map<String, String> toMap() => {
    'readingProgression': rtl ? 'rtl' : 'ltr',
    if (paper != null && ink != null) ...{
      'readeenPaper': _hex(paper!),
      'readeenInk': _hex(ink!),
    },
  };

  static String _hex(Color color) =>
      '#${(color.toARGB32() & 0xffffff).toRadixString(16).padLeft(6, '0')}';

  @override
  bool operator ==(Object other) =>
      other is ReadeenPdfStyle &&
      other.rtl == rtl &&
      other.paper == paper &&
      other.ink == ink;

  @override
  int get hashCode => Object.hash(rtl, paper, ink);
}
