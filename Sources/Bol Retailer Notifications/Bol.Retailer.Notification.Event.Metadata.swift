#if Notifications
    public import Bol_Retailer_Types
    import Coder_Macros
    public import JSON
    public import JSON_Macros

    extension Bol.Retailer.Notification.Event {
        @Coded(nulls: .omitted)
        @frozen public struct Metadata: JSON.Coded, Hashable, Sendable {
            @Named("countryCode")
            public var country: Swift.String?

            public init(country: Swift.String? = nil) {
                self.country = country
            }
        }
    }
#endif
