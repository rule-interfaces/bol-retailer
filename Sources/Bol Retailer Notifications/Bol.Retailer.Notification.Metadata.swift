#if Notifications
    public import Bol_Retailer_Types
    public import Coder
    import Coder_Macros
    public import GS1_General_Specifications_Standard
    import GS1_General_Specifications_Standard_JSON
    public import JSON
    public import JSON_Macros

    extension Bol.Retailer.Notification {
        @Coded(nulls: .omitted)
        @frozen public struct Metadata: JSON.Coded, Hashable, Sendable {
            @Named("BPID")
            public var bpid: Swift.String?

            public var country: Swift.String?

            public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>?

            public init(
                bpid: Swift.String? = nil,
                country: Swift.String? = nil,
                ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>? = nil
            ) {
                self.bpid = bpid
                self.country = country
                self.ean = ean
            }
        }
    }
#endif
