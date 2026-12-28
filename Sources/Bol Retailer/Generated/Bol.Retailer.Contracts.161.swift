public import Bol_Retailer_Types

extension Bol.Retailer.Path.Shared {
    public struct ProcessStatus: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Shared {
    public var processStatus: Bol.Retailer.Path.Shared.ProcessStatus { .init(contract: contract) }
}

extension Bol.Retailer.Path.Shared.ProcessStatus {
    public func get(
        entityId: String,
        eventType: BolRetailerContracts.API.Shared.ProcessStatus.Request.GetQuery.EventType,
        page: Int32? = nil
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatusResponse {
        try await self.contract.shared.processStatus.get(BolRetailerContracts.API.Shared.ProcessStatus.Request.GetQuery(entityId: entityId, eventType: eventType, page: page))
    }

    public func create(processStatusQueries: [Bol.Retailer.ProcessStatusId]) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatusResponse {
        try await self.contract.shared.processStatus.create(BolRetailerContracts.API.Shared.ProcessStatus.Request.Create(processStatusQueries: processStatusQueries))
    }
}
