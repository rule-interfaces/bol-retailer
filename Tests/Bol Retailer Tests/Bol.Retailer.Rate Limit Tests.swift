import Bol_Retailer
import IETF_RFC_9110
import Testing

@Suite struct `Bol.Retailer.Rate Limit Tests` {}

extension `Bol.Retailer.Rate Limit Tests` {
    @Test
    func `the headers of a reply are numbers, whatever their capitals`() {
        let headers: IETF.RFC.`9110`.Message.Headers = [
            .init(name: .init(unchecked: "x-ratelimit-limit"), value: .init(unchecked: "25")),
            .init(name: .init(unchecked: "X-RateLimit-Remaining"), value: .init(unchecked: "0")),
            .init(name: .init(unchecked: "X-RATELIMIT-RESET"), value: .init(unchecked: "3")),
            .init(name: .init(unchecked: "Retry-After"), value: .init(unchecked: "7")),
        ]
        #expect(
            Bol.Retailer.RateLimit(headers: headers)
                == .init(limit: 25, remaining: 0, reset: .seconds(3), retryAfter: .seconds(7))
        )
    }

    @Test
    func `a reply without them has none`() {
        #expect(Bol.Retailer.RateLimit(headers: []) == .init())
    }
}
