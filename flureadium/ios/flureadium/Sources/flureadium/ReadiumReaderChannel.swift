import Foundation
import Flutter
import ReadiumShared

class ReadiumReaderChannel: FlutterMethodChannel {
  // Compiles fine without this init, but then mysteriously crashes later with EXC_BAD_ACCESS when calling any member function later.
  init(name: String, binaryMessenger messenger: FlutterBinaryMessenger) {
    super.init(
      name: name, binaryMessenger: messenger, codec: FlutterStandardMethodCodec.sharedInstance(),
      taskQueue: nil)
  }

  func onPageChanged(locator: Locator) {
    invokeMethod("onPageChanged", arguments: locator.jsonString as String?)
  }

  func onExternalLinkActivated(url: URL) {
    invokeMethod("onExternalLinkActivated", arguments: url.absoluteString as String?)
  }

  /// Reports a tap on content, in points relative to the navigator's view.
  /// Dart decodes the pair as an `Offset`.
  func onTap(position: CGPoint) {
    invokeMethod("onTap", arguments: ["x": Double(position.x), "y": Double(position.y)])
  }

  /// Readeen: the reader tapped a decoration, such as a highlight.
  func onReadeenDecorationTap(id: String, group: String) {
    invokeMethod("onReadeenDecorationTap", arguments: ["id": id, "group": group])
  }

  /// Readeen: the reader chose Highlight in the text-selection menu.
  func onReadeenHighlight(locatorJson: String) {
    invokeMethod("onReadeenHighlight", arguments: locatorJson)
  }
}
