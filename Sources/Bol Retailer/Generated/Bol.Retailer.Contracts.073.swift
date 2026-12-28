public import Bol_Retailer_Types
public import Coder
public import GS1_General_Specifications_Standard
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Bol.Retailer.Path.Retailer {
    public struct Offers: Sendable {
        package let contract: BolRetailerContracts.API
    }
}

extension Bol.Retailer.Path.Retailer {
    public var offers: Bol.Retailer.Path.Retailer.Offers { .init(contract: contract) }
}

extension Bol.Retailer.Path.Retailer.Offers {
    public func get(
        offerIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        eans: [String]? = nil,
        reference: String? = nil,
        forSale: Bool? = nil,
        lastModifiedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageSize: Int32? = nil,
        cursor: String? = nil
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.OfferListResponse {
        try await self.contract.retailer.offers.get(
            BolRetailerContracts.API.Retailer.Offers.Request.GetQuery(
                offerIds: offerIds,
                eans: eans,
                reference: reference,
                forSale: forSale,
                lastModifiedDateTime: lastModifiedDateTime,
                pageSize: pageSize,
                cursor: cursor
            )
        )
    }

    public func create(
        ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>,
        condition: Bol.Retailer.Condition,
        pricing: Bol.Retailer.Pricing,
        fulfilment: Bol.Retailer.Fulfilment,
        unknownProductTitle: String? = nil,
        economicOperatorId: String? = nil,
        reference: String? = nil,
        onHoldByRetailer: Bool? = nil,
        countryAvailabilities: [Bol.Retailer.CreateCountryAvailability]? = nil,
        stock: Bol.Retailer.CreateStock? = nil
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.RetailerOffer {
        try await self.contract.retailer.offers.create(
            BolRetailerContracts.API.Retailer.Offers.Request.Create(
                ean: ean,
                condition: condition,
                pricing: pricing,
                fulfilment: fulfilment,
                unknownProductTitle: unknownProductTitle,
                economicOperatorId: economicOperatorId,
                reference: reference,
                onHoldByRetailer: onHoldByRetailer,
                countryAvailabilities: countryAvailabilities,
                stock: stock
            )
        )
    }
}
