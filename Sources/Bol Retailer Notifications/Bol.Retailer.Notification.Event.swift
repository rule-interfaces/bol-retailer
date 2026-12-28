#if Notifications
    public import Bol_Retailer_Types
    import Coder_Macros
    public import JSON
    public import JSON_Macros

    extension Bol.Retailer.Notification {
        @Coded(nulls: .omitted)
        @frozen public struct Event: JSON.Coded, Hashable, Sendable {
            /// The kind of thing the event is about, as the subscription names it.
            public var resource: Bol.Retailer.SubscriptionResponse.Resources

            /// What happened to it, such as `NEW`.
            public var type: Swift.String?

            /// What the event is about: a shipment's id, or for `PROCESS_STATUS` the id of the process status.
            public var resourceId: Swift.String?

            public init(
                resource: Bol.Retailer.SubscriptionResponse.Resources,
                type: Swift.String? = nil,
                resourceId: Swift.String? = nil
            ) {
                self.resource = resource
                self.type = type
                self.resourceId = resourceId
            }
        }
    }
#endif
