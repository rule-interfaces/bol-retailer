public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommissionFailedQuery: Hashable, Sendable, JSON.Coded {
        public var index: Double
        public var status: Int32
        public var violations: [Bol.Retailer.Violation]

        public init(index: Double, status: Int32, violations: [Bol.Retailer.Violation]) {
            self.index = index
            self.status = status
            self.violations = violations
        }
    }
}
