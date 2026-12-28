public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Norm: Hashable, Sendable, JSON.Coded {
        public var condition: String
        public var value: Double

        public init(condition: String, value: Double) {
            self.condition = condition
            self.value = value
        }
    }
}
