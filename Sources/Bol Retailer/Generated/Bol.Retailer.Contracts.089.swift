public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer {
    public struct Orders: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer {
    public var orders: Bol.Retailer.Path.Retailer.Orders { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Orders {
    public func get(
        page: Int32? = nil,
        fulfilmentMethod: BolRetailerContracts.API.Retailer.Orders.Request.GetQuery.FulfilmentMethod? = nil,
        status: BolRetailerContracts.API.Retailer.Orders.Request.GetQuery.Status? = nil,
        changeIntervalMinute: Int32? = nil,
        latestChangeDate: String? = nil,
        vvbOnly: Bool? = nil
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ReducedOrders {
        try await self.contract.retailer.orders.get(
            BolRetailerContracts.API.Retailer.Orders.Request.GetQuery(
                page: page,
                fulfilmentMethod: fulfilmentMethod,
                status: status,
                changeIntervalMinute: changeIntervalMinute,
                latestChangeDate: latestChangeDate,
                vvbOnly: vvbOnly
            )
        )
    }
}
