#if Notifications
    public import Bol_Retailer_Types
    import Coder_Macros
    public import JSON
    public import JSON_Macros

    extension Bol.Retailer.Notification {
        @Coded(nulls: .omitted)
        @frozen public struct Event: JSON.Coded, Hashable, Sendable {
            public var resource: Bol.Retailer.SubscriptionResponse.Resources

            public var type: Swift.String?

            @Named("resourceId")
            public var identifier: Swift.String?

            public init(
                resource: Bol.Retailer.SubscriptionResponse.Resources,
                type: Swift.String? = nil,
                identifier: Swift.String? = nil
            ) {
                self.resource = resource
                self.type = type
                self.identifier = identifier
            }
        }
    }
#endif
