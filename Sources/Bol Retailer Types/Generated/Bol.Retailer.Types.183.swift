import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingMethodScore: Hashable, Sendable, JSON.Coded {
        @Named("shippingMethod")
        public var shippingMethod: Bol.Retailer.ShippingMethodScore.ShippingMethod
        public var score: Int32
        public var weight: Double
        @Named("kpiScores")
        public var kpiScores: [Bol.Retailer.QualityKpiScore]

        public init(shippingMethod: Bol.Retailer.ShippingMethodScore.ShippingMethod, score: Int32, weight: Double, kpiScores: [Bol.Retailer.QualityKpiScore]) {
            self.shippingMethod = shippingMethod
            self.score = score
            self.weight = weight
            self.kpiScores = kpiScores
        }
    }
}

extension Bol.Retailer.ShippingMethodScore.ShippingMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SHIPPING_VIA_BOL": .shippingViaBol
            case "LOGISTICS_VIA_BOL": .logisticsViaBol
            case "OWN_SHIPPING": .ownShipping
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .shippingViaBol: "SHIPPING_VIA_BOL"
        case .logisticsViaBol: "LOGISTICS_VIA_BOL"
        case .ownShipping: "OWN_SHIPPING"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.ShippingMethodScore {
    public enum ShippingMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shippingViaBol
        case logisticsViaBol
        case ownShipping
        case other(String)
    }
}
