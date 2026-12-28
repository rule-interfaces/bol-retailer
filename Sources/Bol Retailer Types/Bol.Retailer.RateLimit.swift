public import Bol
public import IETF_RFC_9110

extension Bol.Retailer {
    /// What a reply says of bol's rate limit for the address that was called, from the headers `X-RateLimit-Limit`,
    /// `X-RateLimit-Remaining`, `X-RateLimit-Reset` and `Retry-After`. A header that a reply lacks, or that is no
    /// whole number, is `nil`.
    @frozen public struct RateLimit: Hashable, Sendable {
        /// The number of requests that the limit allows.
        public var limit: Int?

        /// The number of requests that are left.
        public var remaining: Int?

        /// The value of `X-RateLimit-Reset` as bol sent it. bol's pages call it the seconds from now, but their example
        /// looks like a Unix time.
        public var reset: Int?

        /// The time to wait before the next request, which bol sends with the status 429.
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
