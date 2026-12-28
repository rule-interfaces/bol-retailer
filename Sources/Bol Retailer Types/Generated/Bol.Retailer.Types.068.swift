public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChunkRecommendationsAttributes: Hashable, Sendable, JSON.Coded {
        public var attributes: [Bol.Retailer.ChunkRecommendationsAttribute]

        public init(attributes: [Bol.Retailer.ChunkRecommendationsAttribute]) {
            self.attributes = attributes
        }
    }
}
