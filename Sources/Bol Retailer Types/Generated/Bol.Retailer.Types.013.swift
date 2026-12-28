public import Coder
import Coder_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_JSON
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkCommissionQuery: Hashable, Sendable, JSON.Coded {
        public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
        @Named("unitPrice")
        public var unitPrice: Double
        public var condition: Bol.Retailer.BulkCommissionQuery.Condition?

        public init(ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>, unitPrice: Double, condition: Bol.Retailer.BulkCommissionQuery.Condition? = nil) {
            self.ean = ean
            self.unitPrice = unitPrice
            self.condition = condition
        }
    }
}

extension Bol.Retailer.BulkCommissionQuery.Condition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NEW": .new
            case "AS_NEW": .asNew
            case "GOOD": .good
            case "REASONABLE": .reasonable
            case "MODERATE": .moderate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "NEW"
        case .asNew: "AS_NEW"
        case .good: "GOOD"
        case .reasonable: "REASONABLE"
        case .moderate: "MODERATE"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.BulkCommissionQuery {
    public enum Condition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case asNew
        case good
        case reasonable
        case moderate
        case other(String)
    }
}
