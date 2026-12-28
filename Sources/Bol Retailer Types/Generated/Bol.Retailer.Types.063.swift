import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestNotificationResponse: Hashable, Sendable, JSON.Coded {
        @Named("resourceId")
        public var resourceId: String
        public var resource: String
        public var type: String

        public init(resourceId: String, resource: String, type: String) {
            self.resourceId = resourceId
            self.resource = resource
            self.type = type
        }
    }
}
