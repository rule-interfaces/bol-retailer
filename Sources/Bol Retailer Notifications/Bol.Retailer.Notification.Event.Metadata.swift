#if Notifications
    public import Bol_Retailer_Types
    public import Coder
    import Coder_Macros
    public import ISO_3166_1
    public import JSON
    import JSON_ISO_3166
    public import JSON_Macros

    extension Bol.Retailer.Notification.Event {
        @Coded(nulls: .omitted)
        @frozen public struct Metadata: JSON.Coded, Hashable, Sendable {
            @Named("countryCode")
            public var country: Coder::Coder.Text<ISO.`3166`.`1`.Code>?

            public init(country: Coder::Coder.Text<ISO.`3166`.`1`.Code>? = nil) {
                self.country = country
            }
        }
    }
#endif
