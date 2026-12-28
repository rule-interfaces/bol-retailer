#if Notifications
    public import Bol_Retailer_Types
    import Coder_Macros
    public import JSON
    public import JSON_Macros

    extension Bol.Retailer {
        /// A message that bol pushes to a subscription, by webhook, Google Pub/Sub or Amazon SQS. Check its signature
        /// before reading it.
        @Coded(nulls: .omitted)
        @frozen public struct Notification: JSON.Coded, Hashable, Sendable {
            public var retailerId: Int64?

            /// The time of the event, not of sending.
            public var timestamp: Swift.String?

            public var event: Bol.Retailer.Notification.Event

            public init(retailerId: Int64? = nil, timestamp: Swift.String? = nil, event: Bol.Retailer.Notification.Event) {
                self.retailerId = retailerId
                self.timestamp = timestamp
                self.event = event
            }
        }
    }
#endif
