#if Notifications
    public import Bol_Retailer_Types
    public import Coder
    import Coder_Macros
    public import IETF_RFC_3986
    public import JSON
    import JSON_IETF_RFC_3986
    public import JSON_Macros

    extension Bol.Retailer.Notification {
        @Coded(nulls: .omitted)
        @frozen public struct Link: JSON.Coded, Hashable, Sendable {
            public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>

            public var method: Swift.String?

            public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, method: Swift.String? = nil) {
                self.url = url
                self.method = method
            }
        }
    }
#endif
