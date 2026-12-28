import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalService: Hashable, Sendable, JSON.Coded {
        @Named("serviceType")
        public var serviceType: String

        public init(serviceType: String) {
            self.serviceType = serviceType
        }
    }
}
