import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductIdsResponse: Hashable, Sendable, JSON.Coded {
        @Named("bolProductId")
        public var bolProductId: String
        public var eans: [Bol.Retailer.ProductIdsEan]

        public init(bolProductId: String, eans: [Bol.Retailer.ProductIdsEan]) {
            self.bolProductId = bolProductId
            self.eans = eans
        }
    }
}
