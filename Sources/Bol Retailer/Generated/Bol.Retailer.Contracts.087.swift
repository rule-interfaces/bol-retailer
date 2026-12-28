public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer {
    public struct Inventory: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer {
    public var inventory: Bol.Retailer.Path.Retailer.Inventory { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Inventory {
    public func get(
        page: Int32? = nil,
        quantity: [String]? = nil,
        stock: String? = nil,
        state: String? = nil,
        query: String? = nil
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.InventoryResponse {
        try await self.contract.retailer.inventory.get(BolRetailerContracts.API.Retailer.Inventory.Request.GetQuery(page: page, quantity: quantity, stock: stock, state: state, query: query))
    }
}
