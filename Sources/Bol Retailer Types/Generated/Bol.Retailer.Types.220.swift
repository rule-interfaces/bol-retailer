public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommissionRange: Hashable, Sendable, JSON.Coded {
        public var lower: Double
        public var upper: Double?

        public init(lower: Double, upper: Double? = nil) {
            self.lower = lower
            self.upper = upper
        }
    }
}
