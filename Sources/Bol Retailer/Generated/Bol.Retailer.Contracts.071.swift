public import Bol_Retailer_Types

extension Bol.Retailer {
    public struct Path: Sendable {
        package let contract: BolRetailerContracts.API

        public init(_ api: BolRetailerContracts.API) { contract = api }
    }
}
