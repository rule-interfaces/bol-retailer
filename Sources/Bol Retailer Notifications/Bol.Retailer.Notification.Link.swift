#if Notifications
    public import Bol_Retailer_Types
    import Coder_Macros
    public import JSON
    public import JSON_Macros

    extension Bol.Retailer.Notification {
        @Coded(nulls: .omitted)
        @frozen public struct Link: JSON.Coded, Hashable, Sendable {
            public var url: Swift.String

            public var method: Swift.String?

            public init(url: Swift.String, method: Swift.String? = nil) {
                self.url = url
                self.method = method
            }
        }
    }
#endif
