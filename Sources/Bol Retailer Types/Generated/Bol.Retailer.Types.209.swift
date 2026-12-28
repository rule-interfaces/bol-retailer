import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommissionDateRange: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: String
        @Named("endDate")
        public var endDate: String
        public var rates: [Bol.Retailer.CommissionDateRate]

        public init(startDate: String, endDate: String, rates: [Bol.Retailer.CommissionDateRate]) {
            self.startDate = startDate
            self.endDate = endDate
            self.rates = rates
        }
    }
}
