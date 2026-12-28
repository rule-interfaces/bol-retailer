public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChunkRecommendationsPredictions: Hashable, Sendable, JSON.Coded {
        public var predictions: [Bol.Retailer.ChunkRecommendationsPrediction]

        public init(predictions: [Bol.Retailer.ChunkRecommendationsPrediction]) {
            self.predictions = predictions
        }
    }
}
