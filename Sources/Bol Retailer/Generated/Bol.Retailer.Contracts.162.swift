public import Bol_Retailer_Types

extension Bol.Retailer.Path.Shared {
    public struct ProcessStatusStep: Sendable {
        package let contract: BolRetailerContracts.API
        package let processStatusId: String
    }
}

extension Bol.Retailer.Path.Shared {
    public func processStatus(_ processStatusId: String) -> Bol.Retailer.Path.Shared.ProcessStatusStep { .init(contract: contract, processStatusId: processStatusId) }
}

extension Bol.Retailer.Path.Shared.ProcessStatusStep {
    public func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus { try await self.contract.shared.processStatus.get(processStatusId: self.processStatusId) }
}
