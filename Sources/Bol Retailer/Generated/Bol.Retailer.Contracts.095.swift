public import Bol_Retailer_Types
public import Coder
public import GS1_General_Specifications_Standard

extension Bol.Retailer.Path.Retailer {
    public struct Replenishments: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer {
    public var replenishments: Bol.Retailer.Path.Retailer.Replenishments { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Replenishments {
    public func get(
        reference: String? = nil,
        ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>? = nil,
        startDate: String? = nil,
        endDate: String? = nil,
        state: [String]? = nil,
        page: Int32? = nil
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ReplenishmentsResponse {
        try await self.contract.retailer.replenishments.get(
            BolRetailerContracts.API.Retailer.Replenishments.Request.GetQuery(reference: reference, ean: ean, startDate: startDate, endDate: endDate, state: state, page: page)
        )
    }

    public func create(
        reference: String,
        labelingByBol: Bool,
        numberOfLoadCarriers: Int32,
        lines: [Bol.Retailer.CreateReplenishmentLine],
        deliveryInfo: BolRetailerContracts.API.Retailer.Replenishments.Request.Create.DeliveryInfo? = nil,
        pickupAppointment: BolRetailerContracts.API.Retailer.Replenishments.Request.Create.PickupAppointment? = nil
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus {
        try await self.contract.retailer.replenishments.create(
            BolRetailerContracts.API.Retailer.Replenishments.Request.Create(
                reference: reference,
                labelingByBol: labelingByBol,
                numberOfLoadCarriers: numberOfLoadCarriers,
                lines: lines,
                deliveryInfo: deliveryInfo,
                pickupAppointment: pickupAppointment
            )
        )
    }
}
