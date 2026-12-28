import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Policy: Hashable, Sendable, JSON.Coded {
        @Named("pointsLeft")
        public var pointsLeft: Int32
        public var violations: [Bol.Retailer.PolicyViolation]?

        public init(pointsLeft: Int32, violations: [Bol.Retailer.PolicyViolation]? = nil) {
            self.pointsLeft = pointsLeft
            self.violations = violations
        }
    }
}
