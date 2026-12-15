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
}

public extension LimechatWidgetDelegate {
    func widgetDidReceiveUnreadCount(_ count: Int) {}
    func widgetDidChangeConversationToken(_ token: String) {}
    func widgetShouldOpenLink(_ link: WidgetLink) -> Bool { false }
}
