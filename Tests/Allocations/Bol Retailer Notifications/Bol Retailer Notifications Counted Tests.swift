#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Bol_Retailer_Notifications
    import Bol_Retailer_Types
    import IETF_RFC_4648
    import Testing

    extension Allocations {
        @Test
        func `A signature without a key`() {
            let signature = Bol.Retailer.Notification.Signature(keyId: "0", signature: .init(bytes: []))
            let body: [UInt8] = []
            Self.record("Bol.Retailer.Notification.Signature.verifies(_:keys:)", expected: 2) {
                Benchmark.consume(signature.verifies(body, keys: []))
            }
        }
    }
#endif
