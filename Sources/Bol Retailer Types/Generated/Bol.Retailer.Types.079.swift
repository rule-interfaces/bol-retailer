public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EconomicOperatorsPage: Hashable, Sendable, JSON.Coded {
        public var operators: [Bol.Retailer.EconomicOperator]
        public var page: Bol.Retailer.OperatorPage

        public init(operators: [Bol.Retailer.EconomicOperator], page: Bol.Retailer.OperatorPage) {
            self.operators = operators
            self.page = page
        }
    }
}
