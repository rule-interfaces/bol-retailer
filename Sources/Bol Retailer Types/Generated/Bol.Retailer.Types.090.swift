import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CountryAvailability: Hashable, Sendable, JSON.Coded {
        @Named("countryCode")
        public var countryCode: Bol.Retailer.CountryAvailability.CountryCode
        @Named("forSale")
        public var forSale: Bool?

        public init(countryCode: Bol.Retailer.CountryAvailability.CountryCode, forSale: Bool? = nil) {
            self.countryCode = countryCode
            self.forSale = forSale
        }
    }
}

extension Bol.Retailer.CountryAvailability.CountryCode {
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

extension Bol.Retailer.CountryAvailability {
    public enum CountryCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nl
        case be
        case other(String)
    }
}
