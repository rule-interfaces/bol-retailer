public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Total: Hashable, Sendable, JSON.Coded {
        public var minimum: Double
        public var maximum: Double?

        public init(minimum: Double, maximum: Double? = nil) {
            self.minimum = minimum
            self.maximum = maximum
        }
    }
}
