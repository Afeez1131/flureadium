import UIKit

/// Readeen: repaints the PDF pages below it in the reader's theme colours.
///
/// iOS has no colour filter for a view's contents, so this stacks blend-mode
/// layers over the page instead. Sepia lifts black ink to the ink colour
/// (screen) and multiplies the paper colour into white (multiply). Night first
/// inverts the page (difference with white), then lifts black to the paper
/// colour and brings white down to the ink colour. Touches pass straight
/// through to the PDF view.
final class ReadeenTintView: UIView {
  override init(frame: CGRect) {
    super.init(frame: frame)
    isUserInteractionEnabled = false
    isHidden = true
  }

  required init?(coder: NSCoder) {
    fatalError("init(coder:) is not supported")
  }

  /// Applies `readeenPaper` / `readeenInk` from [style]; both missing clears
  /// the tint.
  func apply(style: [String: Any]?) {
    subviews.forEach { $0.removeFromSuperview() }
    guard let paper = (style?["readeenPaper"] as? String).flatMap(Self.color(hex:)),
      let ink = (style?["readeenInk"] as? String).flatMap(Self.color(hex:))
    else {
      isHidden = true
      return
    }
    let layers: [(UIColor, String)] =
      Self.luminance(paper) < 0.5
      ? [(.white, "differenceBlendMode"), (paper, "screenBlendMode"), (ink, "multiplyBlendMode")]
      : [(ink, "screenBlendMode"), (paper, "multiplyBlendMode")]
    for (color, blend) in layers {
      let layerView = UIView()
      layerView.isUserInteractionEnabled = false
      layerView.backgroundColor = color
      layerView.layer.compositingFilter = blend
      addPinnedSubview(layerView)
    }
    isHidden = false
  }

  private static func color(hex: String) -> UIColor? {
    let digits = hex.hasPrefix("#") ? String(hex.dropFirst()) : hex
    guard digits.count == 6, let value = UInt32(digits, radix: 16) else { return nil }
    return UIColor(
      red: CGFloat((value >> 16) & 0xff) / 255,
      green: CGFloat((value >> 8) & 0xff) / 255,
      blue: CGFloat(value & 0xff) / 255,
      alpha: 1)
  }

  private static func luminance(_ color: UIColor) -> CGFloat {
    var red: CGFloat = 0
    var green: CGFloat = 0
    var blue: CGFloat = 0
    color.getRed(&red, green: &green, blue: &blue, alpha: nil)
    return 0.2126 * red + 0.7152 * green + 0.0722 * blue
  }
}
