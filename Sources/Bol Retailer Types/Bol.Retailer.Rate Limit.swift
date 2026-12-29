public import Bol
public import IETF_RFC_9110

extension Bol.Retailer {
    public typealias RateLimit = `Rate Limit`

    @frozen public struct `Rate Limit`: Hashable, Sendable {
        public var limit: Int?

        public var remaining: Int?

        public var reset: Int?

        public var retryAfter: Swift.Duration?

        public init(limit: Int? = nil, remaining: Int? = nil, reset: Int? = nil, retryAfter: Swift.Duration? = nil) {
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
            limit: Self.number("X-RateLimit-Limit", in: headers),
            remaining: Self.number("X-RateLimit-Remaining", in: headers),
            reset: Self.number("X-RateLimit-Reset", in: headers),
            retryAfter: IETF.RFC.`9110`.Retry.wait(in: headers)
        )
    }

    private static func number(_ name: Swift.String, in headers: IETF.RFC.`9110`.Message.Headers) -> Int? {
        headers[IETF.RFC.`9110`.Field.Name(unchecked: name)].first.flatMap { Int($0.text) }
    }
}
