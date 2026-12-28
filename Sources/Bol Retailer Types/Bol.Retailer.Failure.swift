public import Bol
public import IETF_RFC_9110

extension Bol.Retailer {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, title: String?, detail: String?, violations: [Bol.Retailer.Failure.Violation])
        case unreachable
        case unreadable
    }
}
