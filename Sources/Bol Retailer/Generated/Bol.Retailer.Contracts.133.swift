public import Bol_Retailer_Types
public import JSON

extension Bol.Retailer.Path.Retailer {
    public struct Offer: Sendable {
        package let contract: BolRetailerContracts.API
        package let offerId: String
    }
}

extension Bol.Retailer.Path.Retailer {
    public func offer(_ offerId: String) -> Bol.Retailer.Path.Retailer.Offer { .init(contract: contract, offerId: offerId) }
}

extension Bol.Retailer.Path.Retailer.Offer {
    public func get() async throws(Bol.Retailer.Failure) -> Bol.Retailer.OfferResponse { try await self.contract.retailer.offers.get(offerId: self.offerId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(
        economicOperatorId: String? = nil,
        reference: String? = nil,
        onHoldByRetailer: Bool? = nil,
        unknownProductTitle: String? = nil,
        fulfilment: BolRetailerContracts.API.Retailer.Offers.Request.Replace.Fulfilment? = nil
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus {
        try await self.contract.retailer.offers.replace(
            offerId: self.offerId,
            BolRetailerContracts.API.Retailer.Offers.Request.Replace(
                economicOperatorId: economicOperatorId,
                reference: reference,
                onHoldByRetailer: onHoldByRetailer,
                unknownProductTitle: unknownProductTitle,
                fulfilment: fulfilment
            )
        )
    }

    public func update(
        unknownProductTitle: String? = nil,
        economicOperatorId: String? = nil,
        onHoldByRetailer: Bool? = nil,
        reference: String? = nil,
        countryAvailabilities: [Bol.Retailer.CreateCountryAvailability]? = nil,
        pricing: Bol.Retailer.Pricing? = nil,
        fulfilment: Bol.Retailer.Fulfilment? = nil,
        stock: Bol.Retailer.UpdateStock? = nil
    ) async throws(Bol.Retailer.Failure) -> JSON {
        try await self.contract.retailer.offers.update(
            offerId: self.offerId,
            BolRetailerContracts.API.Retailer.Offers.Request.Update(
                unknownProductTitle: unknownProductTitle,
                economicOperatorId: economicOperatorId,
                onHoldByRetailer: onHoldByRetailer,
                reference: reference,
                countryAvailabilities: countryAvailabilities,
                pricing: pricing,
                fulfilment: fulfilment,
                stock: stock
            )
        )
    }

    public func delete() async throws(Bol.Retailer.Failure) -> JSON { try await self.contract.retailer.offers.delete(offerId: self.offerId) }
}
