public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Link: Hashable, Sendable, JSON.Coded {
        public var href: String?
        public var rel: String?
        public var method: String?
        public var hreflang: String?
        public var title: String?
        public var type: String?
        public var deprecation: String?
        public var profile: String?
        public var name: String?
        public var templated: Bool?

        public init(
            href: String? = nil,
            rel: String? = nil,
            method: String? = nil,
            hreflang: String? = nil,
            title: String? = nil,
            type: String? = nil,
            deprecation: String? = nil,
            profile: String? = nil,
            name: String? = nil,
            templated: Bool? = nil
        ) {
            self.href = href
            self.rel = rel
            self.method = method
            self.hreflang = hreflang
            self.title = title
            self.type = type
            self.deprecation = deprecation
            self.profile = profile
            self.name = name
            self.templated = templated
        }
    }
}
