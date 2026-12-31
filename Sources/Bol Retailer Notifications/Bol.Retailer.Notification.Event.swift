#if Notifications
    public import Bol_Retailer_Types
    import Coder_Macros
    public import JSON
    public import JSON_Macros
    import Product_Macro

    extension Bol.Retailer.Notification {
        @Memberwise
        @Coded(nulls: .omitted)
        @frozen public struct Event: JSON.Coded, Hashable, Sendable {
            public var resource: Bol.Retailer.SubscriptionResponse.Resources

            public var type: Swift.String?

            @Named("resourceId")
            public var identifier: Swift.String? = nil

            public var metadata: Bol.Retailer.Notification.Event.Metadata?

            public var links: [Bol.Retailer.Notification.Link]?
        }
    }
#endif
