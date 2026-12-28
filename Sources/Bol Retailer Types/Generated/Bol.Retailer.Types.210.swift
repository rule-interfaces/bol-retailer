public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferInsightsPeriod: Hashable, Sendable, JSON.Coded {
        public var year: Int32
        public var day: Int32?
        public var week: Int32?
        public var month: Int32?

        public init(year: Int32, day: Int32? = nil, week: Int32? = nil, month: Int32? = nil) {
            self.year = year
            self.day = day
            self.week = week
            self.month = month
        }
    }
}
