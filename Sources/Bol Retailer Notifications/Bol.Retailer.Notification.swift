#if Notifications
    public import Bol_Retailer_Types
    import Byte
    public import Coder
    import Coder_Macros
    public import IETF_RFC_3339
    public import JSON
    import JSON_IETF_RFC_3339
    public import JSON_Macros
    import Product_Macro

    extension Bol.Retailer {
        @Memberwise
        @Coded(nulls: .omitted)
        @frozen public struct Notification: JSON.Coded, Hashable, Sendable {
            @Named("retailerId")
            public var retailer: Bol.Retailer.Notification.Retailer? = nil

            public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

            public var event: Bol.Retailer.Notification.Event

            public var metadata: Bol.Retailer.Notification.Metadata?

            public var links: [Bol.Retailer.Notification.Link]?
        }
    }

    extension Bol.Retailer.Notification {
        public init?(_ body: [UInt8], signed signature: Signature, keys: [Bol.Retailer.SignatureKey]) throws(JSON.Error) {
            guard signature.verifies(body, keys: keys) else { return nil }
            let content = body.map(Byte.init(bitPattern:))
            self = try Self.coder.parse(content.span)
        }
    }
#endif
