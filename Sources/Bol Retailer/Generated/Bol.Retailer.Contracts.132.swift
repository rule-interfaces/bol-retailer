public import Bol_Retailer_Types
public import Byte

extension Bol.Retailer.Path.Retailer.WhiteSpots {
    public struct Export: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer.WhiteSpots {
    public var export: Bol.Retailer.Path.Retailer.WhiteSpots.Export { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.WhiteSpots.Export {
    public func get() async throws(Bol.Retailer.Failure) -> [Byte] { try await self.contract.retailer.whiteSpots.export.get() }
}
