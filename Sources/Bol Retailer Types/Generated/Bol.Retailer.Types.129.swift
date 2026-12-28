public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetailerRatingCounts: Hashable, Sendable, JSON.Coded {
        public var total: Int32
        public var positive: Int32
        public var negative: Int32
        public var excluded: Int32

        public init(total: Int32, positive: Int32, negative: Int32, excluded: Int32) {
            self.total = total
            self.positive = positive
            self.negative = negative
            self.excluded = excluded
        }
    }
}
