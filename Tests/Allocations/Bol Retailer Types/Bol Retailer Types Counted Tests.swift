#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Bol_Retailer_Types
    import Byte
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Lists of commission`() {
            let rates: [Bol.Retailer.CommissionRate] = []
            let succeeded: [Bol.Retailer.CommissionSuccessfulQuery] = []
            let failed: [Bol.Retailer.CommissionFailedQuery] = []
            Self.record("Bol.Retailer.CommissionSuccessfulQuery.init(index:status:commissionRates:)", expected: 0) {
                Benchmark.consume(Bol.Retailer.CommissionSuccessfulQuery(index: 0, status: 200, commissionRates: rates))
            }
            Self.record("Bol.Retailer.BulkCommissionRatesMultiStatusResponse.init(successfulQueries:failedQueries:)", expected: 0) {
                Benchmark.consume(Bol.Retailer.BulkCommissionRatesMultiStatusResponse(successfulQueries: succeeded, failedQueries: failed))
            }
        }

        @Test
        func `A choice read from text`() {
            let choice = Bol.Retailer.Alternatives<Bool> { _ in
                true
            } write: { _ in
                .bool(true)
            }
            let content: [Byte] = "true".utf8.map(Byte.init(bitPattern:))
            Self.record("Bol.Retailer.Alternatives.parse(_:)", expected: 0) {
                do {
                    Benchmark.consume(try choice.parse(content.span))
                } catch {}
            }
        }
    }
#endif
