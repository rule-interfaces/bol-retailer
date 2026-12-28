public import Bol_Retailer_Types
public import Byte

extension Bol.Retailer.Path.Retailer.Replenishments {
    public struct ProductLabels: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Replenishments {
    public var productLabels: Bol.Retailer.Path.Retailer.Replenishments.ProductLabels { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Replenishments.ProductLabels {
    public func create(products: [Bol.Retailer.ProductLabelsProduct]) async throws(Bol.Retailer.Failure) -> [Byte] {
        try await self.contract.retailer.replenishments.productLabels.create(BolRetailerContracts.API.Retailer.Replenishments.ProductLabels.Request.Create(products: products))
    }
}
