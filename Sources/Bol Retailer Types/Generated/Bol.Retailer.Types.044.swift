public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplenishmentsResponse: Hashable, Sendable, JSON.Coded {
        public var replenishments: [Bol.Retailer.ReducedReplenishment]

        public init(replenishments: [Bol.Retailer.ReducedReplenishment]) {
            self.replenishments = replenishments
        }
    }
}
