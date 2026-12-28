public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitoringSystem: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var strike: Bol.Retailer.Strike?

        public init(description: String, strike: Bol.Retailer.Strike? = nil) {
            self.description = description
            self.strike = strike
        }
    }
}
