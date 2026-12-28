public import Bol_Retailer_Types

extension Bol.Retailer.Path.Retailer {
    public struct Transport: Sendable {
        package let contract: BolRetailerContracts.API
        package let transportId: String
    }
}

extension Bol.Retailer.Path.Retailer {
    public func transport(_ transportId: String) -> Bol.Retailer.Path.Retailer.Transport { .init(contract: contract, transportId: transportId) }
}

extension Bol.Retailer.Path.Retailer.Transport {
    public func update(transporterCode: String? = nil, trackAndTrace: String? = nil) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus {
        try await self.contract.retailer.transports.update(
            transportId: self.transportId,
            BolRetailerContracts.API.Retailer.Transports.Request.Update(transporterCode: transporterCode, trackAndTrace: trackAndTrace)
        )
    }
}
