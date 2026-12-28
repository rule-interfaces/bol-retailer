public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer.Content {
    public struct ChunkRecommendations: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.Content {
    public var chunkRecommendations: Bol.Retailer.Path.Retailer.Content.ChunkRecommendations { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Content.ChunkRecommendations {
    public func create(productContents: [Bol.Retailer.ChunkRecommendationsAttributes]) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ChunkRecommendationsResponse {
        try await self.contract.retailer.content.chunkRecommendations.create(BolRetailerContracts.API.Retailer.Content.ChunkRecommendations.Request.Create(productContents: productContents))
    }
}
