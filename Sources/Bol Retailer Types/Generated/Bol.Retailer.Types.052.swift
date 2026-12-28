public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KpiScore: Hashable, Sendable, JSON.Coded {
        public var kpi: Bol.Retailer.KpiScore.Kpi
        public var norm: Bol.Retailer.BetaNorm
        public var period: Bol.Retailer.Period
        public var excluded: Bool
        public var score: Bol.Retailer.BetaScore?

        public init(kpi: Bol.Retailer.KpiScore.Kpi, norm: Bol.Retailer.BetaNorm, period: Bol.Retailer.Period, excluded: Bool, score: Bol.Retailer.BetaScore? = nil) {
            self.kpi = kpi
            self.norm = norm
            self.period = period
            self.excluded = excluded
            self.score = score
        }
    }
}

extension Bol.Retailer.KpiScore.Kpi {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CANCELLATIONS": .cancellations
            case "CASE_ITEM_RATIO": .caseItemRatio
            case "FULFILMENT": .fulfilment
            case "HANDOVER": .handover
            case "ON_TIME": .onTime
            case "RESPONSE_TIME": .responseTime
            case "RETURNS": .returns
            case "REVIEWS": .reviews
            case "TRACK_AND_TRACE": .trackAndTrace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancellations: "CANCELLATIONS"
        case .caseItemRatio: "CASE_ITEM_RATIO"
        case .fulfilment: "FULFILMENT"
        case .handover: "HANDOVER"
        case .onTime: "ON_TIME"
        case .responseTime: "RESPONSE_TIME"
        case .returns: "RETURNS"
        case .reviews: "REVIEWS"
        case .trackAndTrace: "TRACK_AND_TRACE"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.KpiScore {
    public enum Kpi: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancellations
        case caseItemRatio
        case fulfilment
        case handover
        case onTime
        case responseTime
        case returns
        case reviews
        case trackAndTrace
        case other(String)
    }
}
