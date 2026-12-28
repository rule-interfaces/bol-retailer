public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAssetsResponse: Hashable, Sendable, JSON.Coded {
        public var assets: [Bol.Retailer.ProductAssets]

        public init(assets: [Bol.Retailer.ProductAssets]) {
            self.assets = assets
        }
    }
}
