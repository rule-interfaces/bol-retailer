public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChunkRecommendationsValue: Hashable, Sendable, JSON.Coded {
        public var value: String

        public init(value: String) {
            self.value = value
        }
    }
}
