import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductRanks: Hashable, Sendable, JSON.Coded {
        public var ranks: [Bol.Retailer.Rank]
        @Named("hasNextPage")
        public var hasNextPage: Bool

        public init(ranks: [Bol.Retailer.Rank], hasNextPage: Bool) {
            self.ranks = ranks
            self.hasNextPage = hasNextPage
        }
    }
}
