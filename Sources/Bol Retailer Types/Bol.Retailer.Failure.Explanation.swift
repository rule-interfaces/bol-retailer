public import Bol
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer.Failure {
    @Coded(nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var title: String?
        public var detail: String?
        public var violations: [Bol.Retailer.Failure.Violation]?

        public init(title: String? = nil, detail: String? = nil, violations: [Bol.Retailer.Failure.Violation]? = nil) {
            self.title = title
            self.detail = detail
            self.violations = violations
        }
    }
}
