#if Notifications
    public import Bol_Retailer_Types
    public import Coder
    import Coder_Macros
    public import IETF_RFC_3339
    public import JSON
    import JSON_IETF_RFC_3339
    public import JSON_Macros

    extension Bol.Retailer {
        @Coded(nulls: .omitted)
        @frozen public struct Notification: JSON.Coded, Hashable, Sendable {
            public var retailerId: Int64?

            public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

            public var event: Bol.Retailer.Notification.Event

            public init(
                retailerId: Int64? = nil,
                timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
                event: Bol.Retailer.Notification.Event
            ) {
                self.retailerId = retailerId
                self.timestamp = timestamp
                self.event = event
            }
        }
    }
#endif
