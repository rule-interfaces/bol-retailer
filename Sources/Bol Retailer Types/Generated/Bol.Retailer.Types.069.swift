public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChunkRecommendationsResponse: Hashable, Sendable, JSON.Coded {
        public var recommendations: [Bol.Retailer.ChunkRecommendationsPredictions]

        public init(recommendations: [Bol.Retailer.ChunkRecommendationsPredictions]) {
            self.recommendations = recommendations
        }
    }
}
