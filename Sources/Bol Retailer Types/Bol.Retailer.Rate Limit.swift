public import Bol
public import Cardinal
public import IETF_RFC_9110

extension Bol.Retailer {
    public typealias RateLimit = `Rate Limit`

    @frozen public struct `Rate Limit`: Hashable, Sendable {
        public var limit: Cardinal?

        public var remaining: Cardinal?

        public var reset: Swift.Duration?

        public var retryAfter: Swift.Duration?

        public init(limit: Cardinal? = nil, remaining: Cardinal? = nil, reset: Swift.Duration? = nil, retryAfter: Swift.Duration? = nil) {
            self.limit = limit
            self.remaining = remaining
            self.reset = reset
            self.retryAfter = retryAfter
        }
    }
}

extension Bol.Retailer.RateLimit {
    public init(headers: IETF.RFC.`9110`.Message.Headers) {
        self.init(
            limit: Self.value("X-RateLimit-Limit", in: headers).flatMap(Cardinal.init),
            remaining: Self.value("X-RateLimit-Remaining", in: headers).flatMap(Cardinal.init),
            reset: Self.value("X-RateLimit-Reset", in: headers).flatMap { Int($0) }.map { .seconds($0) },
            retryAfter: IETF.RFC.`9110`.Retry.wait(in: headers)
        )
    }

    private static func value(_ name: Swift.String, in headers: IETF.RFC.`9110`.Message.Headers) -> Swift.String? {
        headers[IETF.RFC.`9110`.Field.Name(unchecked: name)].first.map { $0.text }
    }
}
