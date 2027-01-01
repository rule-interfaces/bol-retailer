#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Bol_Retailer
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("BolRetailerContracts.API.Retailer.Offers.NotForSaleReasons.Get.route", expected: 4) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Offers.NotForSaleReasons.Get.route)
            }
            Self.record("BolRetailerContracts.API.Retailer.Offers.Export.Create.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Offers.Export.Create.route) }
            Self.record("BolRetailerContracts.API.Retailer.Offers.Export.Get.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Offers.Export.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.Offers.Export.Get.reply", expected: 1) { Benchmark.consume(BolRetailerContracts.API.Retailer.Offers.Export.Get.reply) }
            Self.record("BolRetailerContracts.API.Retailer.Offers.Unpublished.Create.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Offers.Unpublished.Create.route) }
            Self.record("BolRetailerContracts.API.Retailer.Offers.Unpublished.Get.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Offers.Unpublished.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.Offers.Unpublished.Get.reply", expected: 1) { Benchmark.consume(BolRetailerContracts.API.Retailer.Offers.Unpublished.Get.reply) }
            Self.record("BolRetailerContracts.API.Retailer.Offers.Price.Replace.route", expected: 4) { Benchmark.consume(BolRetailerContracts.API.Retailer.Offers.Price.Replace.route) }
            Self.record("BolRetailerContracts.API.Retailer.Offers.Stock.Replace.route", expected: 4) { Benchmark.consume(BolRetailerContracts.API.Retailer.Offers.Stock.Replace.route) }
            Self.record("BolRetailerContracts.API.Retailer.Offers.GetQuery.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Offers.GetQuery.route) }
            Self.record("BolRetailerContracts.API.Retailer.Offers.Create.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Offers.Create.route) }
            Self.record("BolRetailerContracts.API.Retailer.Offers.GetOfferId.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Offers.GetOfferId.route) }
            Self.record("BolRetailerContracts.API.Retailer.Offers.Replace.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Offers.Replace.route) }
            Self.record("BolRetailerContracts.API.Retailer.Offers.Update.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Offers.Update.route) }
            Self.record("BolRetailerContracts.API.Retailer.Offers.Delete.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Offers.Delete.route) }
            Self.record("BolRetailerContracts.API.Retailer.Commission.Create.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Commission.Create.route) }
            Self.record("BolRetailerContracts.API.Retailer.Commission.Get.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Commission.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.Commissions.Create.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Commissions.Create.route) }
            Self.record("BolRetailerContracts.API.Retailer.Insights.Offer.Get.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Insights.Offer.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.Insights.Performance.Indicator.Get.route", expected: 2) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Insights.Performance.Indicator.Get.route)
            }
            Self.record("BolRetailerContracts.API.Retailer.Insights.ProductRanks.Get.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Insights.ProductRanks.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.Insights.SalesForecast.Get.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Insights.SalesForecast.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.Insights.SearchTerms.Get.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Insights.SearchTerms.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.Inventory.Get.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Inventory.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.Invoices.Specification.Get.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Invoices.Specification.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.Invoices.Specification.Spreadsheet.route", expected: 3) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Invoices.Specification.Spreadsheet.route)
            }
            Self.record("BolRetailerContracts.API.Retailer.Invoices.GetQuery.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Invoices.GetQuery.route) }
            Self.record("BolRetailerContracts.API.Retailer.Invoices.GetInvoiceId.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Invoices.GetInvoiceId.route) }
            Self.record("BolRetailerContracts.API.Retailer.Invoices.Pdf.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Invoices.Pdf.route) }
            Self.record("BolRetailerContracts.API.Retailer.Orders.Cancellation.Cancel.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Orders.Cancellation.Cancel.route) }
            Self.record("BolRetailerContracts.API.Retailer.Orders.GetQuery.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Orders.GetQuery.route) }
            Self.record("BolRetailerContracts.API.Retailer.Orders.GetOrderId.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Orders.GetOrderId.route) }
            Self.record("BolRetailerContracts.API.Retailer.Products.Categories.Get.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Products.Categories.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.Products.List.Create.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Products.List.Create.route) }
            Self.record("BolRetailerContracts.API.Retailer.Products.ListFilters.Get.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Products.ListFilters.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.Products.Assets.Get.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Products.Assets.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.Products.Offers.Get.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Products.Offers.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.Products.Placement.Get.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Products.Placement.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.Products.PriceStarBoundaries.Get.route", expected: 3) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Products.PriceStarBoundaries.Get.route)
            }
            Self.record("BolRetailerContracts.API.Retailer.Products.ProductIds.Get.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Products.ProductIds.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.Products.Ratings.Get.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Products.Ratings.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.Replenishments.DeliveryDates.Get.route", expected: 2) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Replenishments.DeliveryDates.Get.route)
            }
            Self.record("BolRetailerContracts.API.Retailer.Replenishments.PickupTimeSlots.Create.route", expected: 4) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Replenishments.PickupTimeSlots.Create.route)
            }
            Self.record("BolRetailerContracts.API.Retailer.Replenishments.ProductDestinations.Create.route", expected: 4) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Replenishments.ProductDestinations.Create.route)
            }
            Self.record("BolRetailerContracts.API.Retailer.Replenishments.ProductDestinations.Get.route", expected: 3) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Replenishments.ProductDestinations.Get.route)
            }
            Self.record("BolRetailerContracts.API.Retailer.Replenishments.ProductLabels.Create.route", expected: 3) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Replenishments.ProductLabels.Create.route)
            }
            Self.record("BolRetailerContracts.API.Retailer.Replenishments.ProductLabels.Create.reply", expected: 1) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Replenishments.ProductLabels.Create.reply)
            }
            Self.record("BolRetailerContracts.API.Retailer.Replenishments.LoadCarrierLabels.Get.route", expected: 4) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Replenishments.LoadCarrierLabels.Get.route)
            }
            Self.record("BolRetailerContracts.API.Retailer.Replenishments.LoadCarrierLabels.Get.reply", expected: 1) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Replenishments.LoadCarrierLabels.Get.reply)
            }
            Self.record("BolRetailerContracts.API.Retailer.Replenishments.PickList.Get.route", expected: 4) { Benchmark.consume(BolRetailerContracts.API.Retailer.Replenishments.PickList.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("BolRetailerContracts.API.Retailer.Replenishments.PickList.Get.reply", expected: 1) { Benchmark.consume(BolRetailerContracts.API.Retailer.Replenishments.PickList.Get.reply) }
            Self.record("BolRetailerContracts.API.Retailer.Replenishments.GetQuery.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Replenishments.GetQuery.route) }
            Self.record("BolRetailerContracts.API.Retailer.Replenishments.Create.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Replenishments.Create.route) }
            Self.record("BolRetailerContracts.API.Retailer.Replenishments.GetReplenishmentId.route", expected: 3) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Replenishments.GetReplenishmentId.route)
            }
            Self.record("BolRetailerContracts.API.Retailer.Replenishments.Replace.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Replenishments.Replace.route) }
            Self.record("BolRetailerContracts.API.Retailer.Retailers.Ratings.Get.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Retailers.Ratings.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.Retailers.PerformanceStatus.Get.route", expected: 3) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Retailers.PerformanceStatus.Get.route)
            }
            Self.record("BolRetailerContracts.API.Retailer.Retailers.KpiScores.Get.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Retailers.KpiScores.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.Retailers.Get.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Retailers.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.Returns.GetQuery.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Returns.GetQuery.route) }
            Self.record("BolRetailerContracts.API.Retailer.Returns.Create.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Returns.Create.route) }
            Self.record("BolRetailerContracts.API.Retailer.Returns.GetReturnId.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Returns.GetReturnId.route) }
            Self.record("BolRetailerContracts.API.Retailer.Returns.Handle.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Returns.Handle.route) }
            Self.record("BolRetailerContracts.API.Retailer.Shipments.Invoices.Requests.Get.route", expected: 2) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Shipments.Invoices.Requests.Get.route)
            }
            Self.record("BolRetailerContracts.API.Retailer.Shipments.Invoices.Upload.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Shipments.Invoices.Upload.route) }
            Self.record("BolRetailerContracts.API.Retailer.Shipments.GetQuery.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Shipments.GetQuery.route) }
            Self.record("BolRetailerContracts.API.Retailer.Shipments.Create.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Shipments.Create.route) }
            Self.record("BolRetailerContracts.API.Retailer.Shipments.GetShipmentId.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Shipments.GetShipmentId.route) }
            Self.record("BolRetailerContracts.API.Retailer.ShippingLabels.DeliveryOptions.Create.route", expected: 4) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.ShippingLabels.DeliveryOptions.Create.route)
            }
            Self.record("BolRetailerContracts.API.Retailer.ShippingLabels.Create.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.ShippingLabels.Create.route) }
            Self.record("BolRetailerContracts.API.Retailer.ShippingLabels.Get.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.ShippingLabels.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.ShippingLabels.Get.reply", expected: 1) { Benchmark.consume(BolRetailerContracts.API.Retailer.ShippingLabels.Get.reply) }
            Self.record("BolRetailerContracts.API.Retailer.Subscriptions.SignatureKeys.Get.route", expected: 2) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Subscriptions.SignatureKeys.Get.route)
            }
            Self.record("BolRetailerContracts.API.Retailer.Subscriptions.Test.Test.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Subscriptions.Test.Test.route) }
            Self.record("BolRetailerContracts.API.Retailer.Subscriptions.WithRemovalToken.Create.route", expected: 4) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Subscriptions.WithRemovalToken.Create.route)
            }
            Self.record("BolRetailerContracts.API.Retailer.Subscriptions.Cleanup.Create.route", expected: 3) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Subscriptions.Cleanup.Create.route)
            }
            Self.record("BolRetailerContracts.API.Retailer.Subscriptions.Get.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Subscriptions.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.Subscriptions.Create.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Subscriptions.Create.route) }
            Self.record("BolRetailerContracts.API.Retailer.Subscriptions.GetSubscriptionId.route", expected: 3) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Subscriptions.GetSubscriptionId.route)
            }
            Self.record("BolRetailerContracts.API.Retailer.Subscriptions.Replace.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Subscriptions.Replace.route) }
            Self.record("BolRetailerContracts.API.Retailer.Subscriptions.Update.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Subscriptions.Update.route) }
            Self.record("BolRetailerContracts.API.Retailer.Subscriptions.Delete.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Subscriptions.Delete.route) }
            Self.record("BolRetailerContracts.API.Retailer.Transports.Update.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Transports.Update.route) }
            Self.record("BolRetailerContracts.API.Retailer.Content.CatalogProducts.Get.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Content.CatalogProducts.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.Content.ChunkRecommendations.Create.route", expected: 4) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.Content.ChunkRecommendations.Create.route)
            }
            Self.record("BolRetailerContracts.API.Retailer.Content.Products.Create.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Content.Products.Create.route) }
            Self.record("BolRetailerContracts.API.Retailer.Content.UploadReport.Get.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Content.UploadReport.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.Promotions.Products.Get.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.Promotions.Products.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.Promotions.GetQuery.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Promotions.GetQuery.route) }
            Self.record("BolRetailerContracts.API.Retailer.Promotions.GetPromotionId.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.Promotions.GetPromotionId.route) }
            Self.record("BolRetailerContracts.API.Retailer.EconomicOperator.Create.route", expected: 4) { Benchmark.consume(BolRetailerContracts.API.Retailer.EconomicOperator.Create.route) }
            Self.record("BolRetailerContracts.API.Retailer.EconomicOperator.Get.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.EconomicOperator.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.EconomicOperator.Replace.route", expected: 4) { Benchmark.consume(BolRetailerContracts.API.Retailer.EconomicOperator.Replace.route) }
            Self.record("BolRetailerContracts.API.Retailer.EconomicOperator.Delete.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.EconomicOperator.Delete.route) }
            Self.record("BolRetailerContracts.API.Retailer.EconomicOperators.Get.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Retailer.EconomicOperators.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.DeliveryPromise.Profiles.Get.route", expected: 3) {
                Benchmark.consume(BolRetailerContracts.API.Retailer.DeliveryPromise.Profiles.Get.route)
            }
            Self.record("BolRetailerContracts.API.Retailer.WhiteSpots.Export.Get.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Retailer.WhiteSpots.Export.Get.route) }
            Self.record("BolRetailerContracts.API.Retailer.WhiteSpots.Export.Get.reply", expected: 1) { Benchmark.consume(BolRetailerContracts.API.Retailer.WhiteSpots.Export.Get.reply) }
            Self.record("BolRetailerContracts.API.Shared.ProcessStatus.GetQuery.route", expected: 2) { Benchmark.consume(BolRetailerContracts.API.Shared.ProcessStatus.GetQuery.route) }
            Self.record("BolRetailerContracts.API.Shared.ProcessStatus.Create.route", expected: 3) { Benchmark.consume(BolRetailerContracts.API.Shared.ProcessStatus.Create.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("BolRetailerContracts.API.Shared.ProcessStatus.GetProcessStatusId.route", expected: 2) {
                Benchmark.consume(BolRetailerContracts.API.Shared.ProcessStatus.GetProcessStatusId.route)
            }
        }
    }
#endif
