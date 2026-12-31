#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Bol_Retailer
    import Bol_Retailer_HTTP_Client
    import HTTP_Client
    import Testing

    extension Allocations {
        @Test
        func `Origin`() {
            Self.record("Bol.Retailer.origin", expected: 1) { Benchmark.consume(Bol.Retailer.origin) }
        }

        @Test
        func `Demo`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in throw .unreachable }
            Self.record("Bol.Retailer.demo(over:)", expected: 4) { Benchmark.consume(Bol.Retailer.demo(over: network)) }
        }
    }
#endif
