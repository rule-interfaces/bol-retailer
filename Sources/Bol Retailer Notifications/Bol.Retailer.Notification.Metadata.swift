#if Notifications
    public import Bol_Retailer_Types
    public import Coder
    import Coder_Macros
    public import GS1_General_Specifications_Standard
    import GS1_General_Specifications_Standard_JSON
    public import ISO_3166_1
    public import JSON
    import JSON_ISO_3166
    public import JSON_Macros

    extension Bol.Retailer.Notification {
        @Coded(nulls: .omitted)
        @frozen public struct Metadata: JSON.Coded, Hashable, Sendable {
            @Named("BPID")
            public var bpid: Swift.String?

            public var country: Coder::Coder.Text<ISO.`3166`.`1`.Code>?

            public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>?

            public init(
                bpid: Swift.String? = nil,
                country: Coder::Coder.Text<ISO.`3166`.`1`.Code>? = nil,
                ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>? = nil
            ) {
                self.bpid = bpid
                self.country = country
                self.ean = ean
            }
        }
    }
#endif
