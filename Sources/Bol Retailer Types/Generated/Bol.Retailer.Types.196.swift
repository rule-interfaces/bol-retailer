import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChunkRecommendationsPrediction: Hashable, Sendable, JSON.Coded {
        @Named("chunkId")
        public var chunkId: String
        public var probability: Double

        public init(chunkId: String, probability: Double) {
            self.chunkId = chunkId
            self.probability = probability
        }
    }
}
