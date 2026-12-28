import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderItemCancellation: Hashable, Sendable, JSON.Coded {
        @Named("orderItemId")
        public var orderItemId: String
        @Named("reasonCode")
        public let reasonCode: Bol.Retailer.OrderItemCancellation.ReasonCode

        public init(orderItemId: String) {
            self.orderItemId = orderItemId
            self.reasonCode = .outOfStockRequestedByCustomerBadConditionHigherShipcostIncorrectPriceNotAvailInTimeNoBolGuaranteeOrderedTwiceRetainItemTechIssueUnfindableItemOther
        }

        private init(orderItemId: String, reasonCode: Bol.Retailer.OrderItemCancellation.ReasonCode) {
            self.orderItemId = orderItemId
            self.reasonCode = reasonCode
        }
    }
}

extension Bol.Retailer.OrderItemCancellation.ReasonCode {
    public var description: String { rawValue }
}

extension Bol.Retailer.OrderItemCancellation {
    public enum ReasonCode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outOfStockRequestedByCustomerBadConditionHigherShipcostIncorrectPriceNotAvailInTimeNoBolGuaranteeOrderedTwiceRetainItemTechIssueUnfindableItemOther =
            "OUT_OF_STOCK, REQUESTED_BY_CUSTOMER, BAD_CONDITION, HIGHER_SHIPCOST, INCORRECT_PRICE, NOT_AVAIL_IN_TIME, NO_BOL_GUARANTEE, ORDERED_TWICE, RETAIN_ITEM, TECH_ISSUE, UNFINDABLE_ITEM, OTHER"
    }
}
