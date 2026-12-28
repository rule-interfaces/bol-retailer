import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkCommissionRatesMultiStatusResponse: Hashable, Sendable, JSON.Coded {
        @Named("successfulQueries")
        public var successfulQueries: [Bol.Retailer.CommissionSuccessfulQuery]
        @Named("failedQueries")
        public var failedQueries: [Bol.Retailer.CommissionFailedQuery]

        public init(successfulQueries: [Bol.Retailer.CommissionSuccessfulQuery], failedQueries: [Bol.Retailer.CommissionFailedQuery]) {
            self.successfulQueries = successfulQueries
            self.failedQueries = failedQueries
        }
    }
}
