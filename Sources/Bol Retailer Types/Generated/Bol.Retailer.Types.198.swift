import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelevanceScore: Hashable, Sendable, JSON.Coded {
        @Named("countryCode")
        public var countryCode: Bol.Retailer.RelevanceScore.CountryCode?
        @Named("relevanceScore")
        public var relevanceScore: Int32?

        public init(countryCode: Bol.Retailer.RelevanceScore.CountryCode? = nil, relevanceScore: Int32? = nil) {
            self.countryCode = countryCode
            self.relevanceScore = relevanceScore
        }
    }
}

extension Bol.Retailer.RelevanceScore.CountryCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NL": .nl
            case "BE": .be
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nl: "NL"
        case .be: "BE"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.RelevanceScore {
    public enum CountryCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nl
        case be
        case other(String)
    }
}
