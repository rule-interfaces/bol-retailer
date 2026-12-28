#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Bol_Retailer
    import Bol_Retailer_HTTP_Client
    import Clock_Concurrency
    import HTTP_Client
    import IETF_RFC_6749
    import IETF_RFC_9110
    import Testing
    import Time

    extension Allocations {
        @Test
        func `Origin`() {
            Self.record("Bol.Retailer.origin", expected: 1) { Benchmark.consume(Bol.Retailer.origin) }
        }

        @Test
        func `Demo`() {
            Self.record("Bol.Retailer.demo", expected: 1) { Benchmark.consume(Bol.Retailer.demo) }
        }

        @Test
        func `Client with its token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let identifier: IETF.RFC.`6749`.Client.Identifier
            let secret: IETF.RFC.`6749`.Client.Secret
            do throws(IETF.RFC.`6749`.Error) {
                identifier = try .init("client")
                secret = try .init("secret")
            } catch {
                return
            }
            let wall = Clock.Wall(fixed: Time.Instant(secondsSinceUnixEpoch: 0))
            Self.record("Bol.Retailer.client(at:identifier:secret:over:wall:)", expected: 17) {
                do {
                    Benchmark.consume(try Bol.Retailer.client(identifier: identifier, secret: secret, over: network, wall: wall))
                } catch {}
            }
        }
    }
#endif
