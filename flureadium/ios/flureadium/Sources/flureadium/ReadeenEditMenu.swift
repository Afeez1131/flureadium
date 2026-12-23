import ObjectiveC
import UIKit

/// Readeen: puts Highlight in the EPUB text-selection menu on iOS 16+.
///
/// Readium 3.5 offers custom editing actions only through `UIMenuController`,
/// which the iOS 16+ edit menu (`UIEditMenuInteraction`) no longer shows. Its
/// web view also builds the menu without calling `super`, so no responder
/// above it can add items. Until the fork moves to Readium 3.11 (which inserts
/// custom actions in `buildMenu` itself), wrap that `buildMenu` to add ours,
/// the same way 3.11 does.
@MainActor
enum ReadeenEditMenu {
  private static var installed = false

  static func install() {
    guard #available(iOS 16.0, *), !installed else { return }
    installed = true
    let selector = #selector(UIResponder.buildMenu(with:))
    guard
      let webView = NSClassFromString("ReadiumNavigator.WebView"),
      let method = class_getInstanceMethod(webView, selector)
    else {
      print("ReadeenEditMenu: Readium web view not found; Highlight menu item unavailable")
      return
    }

    typealias BuildMenu = @convention(c) (AnyObject, Selector, UIMenuBuilder) -> Void
    let original = unsafeBitCast(method_getImplementation(method), to: BuildMenu.self)
    let wrapped: @convention(block) (AnyObject, UIMenuBuilder) -> Void = { view, builder in
      original(view, selector, builder)
      builder.insertChild(highlightMenu(), atStartOfMenu: .standardEdit)
    }
    method_setImplementation(method, imp_implementationWithBlock(wrapped))
  }

  private static func highlightMenu() -> UIMenu {
    let highlight = UIAction(title: "Highlight") { _ in
      // Sent from the first responder up the chain to EdgeTapInterceptView.
      UIApplication.shared.sendAction(
        #selector(EdgeTapInterceptView.readeenHighlightSelection), to: nil, from: nil, for: nil)
    }
    return UIMenu(title: "", options: .displayInline, children: [highlight])
  }
}
