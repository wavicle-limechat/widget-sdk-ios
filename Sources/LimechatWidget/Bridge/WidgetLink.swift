import Foundation

/// A link tapped in the widget, passed to `widgetShouldOpenLink(_:)`
public struct WidgetLink {
    public struct Product {
        public let id: String?
        public let variantId: String?
        public let title: String?
        public let url: URL?
    }

    public let url: URL
    public let source: String?
    public let linkType: String?
    public let label: String?
    public let product: Product?

    /// nil for anything but http(s)
    init?(message: [String: Any]) {
        guard let url = message.text("url").flatMap(URL.init(string:)),
              let scheme = url.scheme?.lowercased(),
              ["http", "https"].contains(scheme) else { return nil }
        self.url = url
        source = message.text("source")
        linkType = message.text("link_type")
        label = message.text("label")
        product = (message["product"] as? [String: Any]).map {
            Product(
                id: $0.text("product_id"),
                variantId: $0.text("variant_id"),
                title: $0.text("title"),
                url: $0.text("product_url").flatMap(URL.init(string:))
            )
        }
    }
}

private extension Dictionary where Key == String, Value == Any {
    func text(_ key: String) -> String? {
        switch self[key] {
        case let value as String: return value.isEmpty ? nil : value
        case let value as NSNumber: return value.stringValue
        default: return nil
        }
    }
}
