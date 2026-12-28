public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkCommissionResponse: Hashable, Sendable, JSON.Coded {
        public var commissions: [Bol.Retailer.Commission]

        public init(commissions: [Bol.Retailer.Commission]) {
            self.commissions = commissions
        }
    }
}
