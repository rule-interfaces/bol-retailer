#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Bol_Retailer
    import HTTP
    import HTTP_Router_Reply
    import Testing

    extension Allocations {
        @Test
        func `Replies that are files`() {
            Self.record("BolRetailerContracts.API.Retailer.Offers.Export.Get.reply", expected: 1) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Offers.Export.Get.reply)
            }
            Self.record("BolRetailerContracts.API.Retailer.Offers.Unpublished.Get.reply", expected: 1) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Offers.Unpublished.Get.reply)
            }
            Self.record("BolRetailerContracts.API.Retailer.Replenishments.LoadCarrierLabels.Get.reply", expected: 1) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Replenishments.LoadCarrierLabels.Get.reply)
            }
            Self.record("BolRetailerContracts.API.Retailer.Replenishments.PickList.Get.reply", expected: 1) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Replenishments.PickList.Get.reply)
            }
            Self.record("BolRetailerContracts.API.Retailer.Replenishments.ProductLabels.Create.reply", expected: 1) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Replenishments.ProductLabels.Create.reply)
            }
            Self.record("BolRetailerContracts.API.Retailer.ShippingLabels.Get.reply", expected: 1) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.ShippingLabels.Get.reply)
            }
            Self.record("BolRetailerContracts.API.Retailer.WhiteSpots.Export.Get.reply", expected: 1) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.WhiteSpots.Export.Get.reply)
            }
        }

        @Test
        func `Following a process that has ended`() async {
            let api = Bol.Retailer.Path(Bol.Retailer.API(sending: { _ in HTTP.Router.Response(status: .notFound) }))
            let ended = Bol.Retailer.ProcessStatus(
                eventType: "CREATE_SHIPMENT",
                description: "d",
                status: .success,
                createTimestamp: .init(text: "2018-11-14T09:34:41+01:00")
            )
            await Self.record("Bol.Retailer.Path.follow(_:every:for:clock:)", expected: 0) {
                do {
                    Benchmark.consume(try await api.follow(ended, clock: ContinuousClock()))
                } catch {}
            }
        }
    }
#endif
