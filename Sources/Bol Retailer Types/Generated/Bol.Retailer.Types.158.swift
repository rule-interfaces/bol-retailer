import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromotionCountryCode: Hashable, Sendable, JSON.Coded {
        @Named("countryCode")
        public var countryCode: Bol.Retailer.PromotionCountryCode.CountryCode

        public init(countryCode: Bol.Retailer.PromotionCountryCode.CountryCode) {
            self.countryCode = countryCode
        }
    }
}

extension Bol.Retailer.PromotionCountryCode.CountryCode {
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

extension Bol.Retailer.PromotionCountryCode {
    public enum CountryCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nl
        case be
        case other(String)
    }
}
