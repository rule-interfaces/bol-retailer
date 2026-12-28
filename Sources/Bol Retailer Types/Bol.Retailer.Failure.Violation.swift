public import Bol
import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer.Failure {
    @Coded
    @frozen public struct Violation: JSON.Coded, Hashable, Sendable {
        public var name: String
        public var reason: String

        public init(name: String, reason: String) {
            self.name = name
            self.reason = reason
        }
    }
}
