public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChunkRecommendationsAttribute: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var values: [Bol.Retailer.ChunkRecommendationsValue]

        public init(id: String, values: [Bol.Retailer.ChunkRecommendationsValue]) {
            self.id = id
            self.values = values
        }
    }
}
