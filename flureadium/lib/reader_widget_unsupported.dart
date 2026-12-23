import 'package:flutter/material.dart';
import 'package:flureadium/flureadium.dart';

import 'reader_channel.dart';

const _viewType = 'dev.mulev.flureadium/ReadiumReaderWidget';

@visibleForTesting
ReadiumReaderChannel createReadiumReaderChannel(
  int id, {
  required ValueChanged<Locator> onPageChanged,
  ValueChanged<String>? onExternalLinkActivated,
  void Function(Offset)? onTap,
}) {
  return ReadiumReaderChannel(
    '$_viewType:$id',
    onPageChanged: onPageChanged,
    onExternalLinkActivated: onExternalLinkActivated,
    onTap: onTap,
  );
}

class ReadiumReaderWidget extends StatelessWidget {
  const ReadiumReaderWidget({
    required this.publication,
    this.initialLocator,
    this.onTap,
    this.onHighlightSelection,
    this.onDecorationTap,
    this.readeenPdfStyle,
    this.onExternalLinkActivated,
    this.onLocatorChanged,
    this.onReady,
    super.key,
  });

  final Publication publication;
  final Locator? initialLocator;

  /// Not invoked on unsupported platforms.
  final void Function(Offset position)? onTap;

  /// Readeen: native selection-menu Highlight (EPUB on Android and iOS only).
  final void Function(Locator selection)? onHighlightSelection;

  /// Readeen: decoration taps. Not invoked on unsupported platforms.
  final void Function(String id, String group)? onDecorationTap;

  /// Readeen: PDF page direction and theme tint (Android and iOS only).
  final ReadeenPdfStyle? readeenPdfStyle;

  final Function(String)? onExternalLinkActivated;
  final void Function(Locator)? onLocatorChanged;

  /// Not invoked on unsupported platforms.
  final VoidCallback? onReady;

  @override
  Widget build(final BuildContext context) =>
      Center(child: Text('ReaderWidget is not available on this platform.'));
}
