import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QualityKpiScore: Hashable, Sendable, JSON.Coded {
        @Named("kpiName")
        public var kpiName: String
        @Named("aggregationLevel")
        public var aggregationLevel: Bol.Retailer.QualityKpiScore.AggregationLevel
        public var score: Double?
        public var norm: Double?

        public init(kpiName: String, aggregationLevel: Bol.Retailer.QualityKpiScore.AggregationLevel, score: Double? = nil, norm: Double? = nil) {
            self.kpiName = kpiName
            self.aggregationLevel = aggregationLevel
            self.score = score
            self.norm = norm
        }
    }
}

extension Bol.Retailer.QualityKpiScore.AggregationLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RETAILER": .retailer
            case "PROPOSITION": .proposition
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .retailer: "RETAILER"
        case .proposition: "PROPOSITION"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.QualityKpiScore {
    public enum AggregationLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case retailer
        case proposition
        case other(String)
    }
}
