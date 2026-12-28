public import Coder
import Coder_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_JSON
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commission: Hashable, Sendable, JSON.Coded {
        @Named("unitPrice")
        public var unitPrice: Double
        @Named("fixedAmount")
        public var fixedAmount: Double
        public var percentage: Double
        @Named("totalCost")
        public var totalCost: Double
        public var reductions: [Bol.Retailer.Reduction]
        public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>?
        public var condition: String?
        @Named("totalCostWithoutReduction")
        public var totalCostWithoutReduction: Double?

        public init(
            unitPrice: Double,
            fixedAmount: Double,
            percentage: Double,
            totalCost: Double,
            reductions: [Bol.Retailer.Reduction],
            ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>? = nil,
            condition: String? = nil,
            totalCostWithoutReduction: Double? = nil
        ) {
            self.unitPrice = unitPrice
            self.fixedAmount = fixedAmount
            self.percentage = percentage
            self.totalCost = totalCost
            self.reductions = reductions
            self.ean = ean
            self.condition = condition
            self.totalCostWithoutReduction = totalCostWithoutReduction
        }
    }
}
