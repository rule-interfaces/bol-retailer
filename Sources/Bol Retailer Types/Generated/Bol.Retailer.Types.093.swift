import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommissionSuccessfulQuery: Hashable, Sendable, JSON.Coded {
        public var index: Double
        public var status: Int32
        @Named("commissionRates")
        public var commissionRates: [Bol.Retailer.CommissionRate]

        public init(index: Double, status: Int32, commissionRates: [Bol.Retailer.CommissionRate]) {
            self.index = index
            self.status = status
            self.commissionRates = commissionRates
        }
    }
}
