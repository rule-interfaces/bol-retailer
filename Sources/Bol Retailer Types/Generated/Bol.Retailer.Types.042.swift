import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductDestinationsResponse: Hashable, Sendable, JSON.Coded {
        @Named("productDestinations")
        public var productDestinations: [Bol.Retailer.ProductDestination]

        public init(productDestinations: [Bol.Retailer.ProductDestination]) {
            self.productDestinations = productDestinations
        }
    }
}
