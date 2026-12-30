#if Notifications
    public import Bol_Retailer_Types
    import Byte
    public import Coder
    import Coder_Macros
    public import IETF_RFC_3339
    public import JSON
    import JSON_IETF_RFC_3339
    public import JSON_Macros

    extension Bol.Retailer {
        @Coded(nulls: .omitted)
        @frozen public struct Notification: JSON.Coded, Hashable, Sendable {
            @Named("retailerId")
            public var retailer: Int64?

            public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

            public var event: Bol.Retailer.Notification.Event

            public init(
                retailer: Int64? = nil,
                timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                event: Bol.Retailer.Notification.Event
            ) {
                self.retailer = retailer
                self.timestamp = timestamp
                self.event = event
            }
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
