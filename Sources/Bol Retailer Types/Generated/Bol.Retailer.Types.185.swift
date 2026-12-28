import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReturnReason: Hashable, Sendable, JSON.Coded {
        @Named("mainReason")
        public var mainReason: String
        @Named("customerComments")
        public var customerComments: String
        @Named("detailedReason")
        public var detailedReason: String?

        public init(mainReason: String, customerComments: String, detailedReason: String? = nil) {
            self.mainReason = mainReason
            self.customerComments = customerComments
            self.detailedReason = detailedReason
        }
    }
}
