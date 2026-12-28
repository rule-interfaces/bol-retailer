import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rank: Hashable, Sendable, JSON.Coded {
        @Named("wasSponsored")
        public var wasSponsored: Bool
        public var rank: Int32
        public var impressions: Int32
        @Named("categoryId")
        public var categoryId: String?
        @Named("searchTerm")
        public var searchTerm: String?

        public init(wasSponsored: Bool, rank: Int32, impressions: Int32, categoryId: String? = nil, searchTerm: String? = nil) {
            self.wasSponsored = wasSponsored
            self.rank = rank
            self.impressions = impressions
            self.categoryId = categoryId
            self.searchTerm = searchTerm
        }
    }
}
