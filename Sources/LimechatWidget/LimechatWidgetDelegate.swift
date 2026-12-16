import Foundation

/// Delegate protocol for widget events
public protocol LimechatWidgetDelegate: AnyObject {
    func widgetDidLoad()
    func widgetDidRequestClose()
    func widgetDidReceiveError(_ error: WidgetError)
    func widgetDidReceiveMessage(_ message: [String: Any])
    func widgetDidReceiveUnreadCount(_ count: Int)
    /// Called when the widget reports a new conversation token (`set-cw-conversation`).
    /// Same as android `WidgetCallback.onConversationTokenChange`.
    func widgetDidChangeConversationToken(_ token: String)
    /// Called when a product link is tapped, with `nativeLinkHandling: true`.
    /// Return true if you opened it. Otherwise the SDK opens it in Safari.
    func widgetShouldOpenLink(_ link: WidgetLink) -> Bool
    /// Called when the visitor taps the widget's back button (`widget-back`).
    /// The SDK does nothing else: close the widget or ask the visitor here.
    func widgetDidPressBack()
    /// Called with every message the widget posts, as sent, before the callback for it.
    func widgetDidReceiveEvent(_ event: [String: Any])
}

public extension LimechatWidgetDelegate {
    func widgetDidReceiveUnreadCount(_ count: Int) {}
    func widgetDidChangeConversationToken(_ token: String) {}
    func widgetShouldOpenLink(_ link: WidgetLink) -> Bool { false }
    func widgetDidPressBack() {}
    func widgetDidReceiveEvent(_ event: [String: Any]) {}
}
