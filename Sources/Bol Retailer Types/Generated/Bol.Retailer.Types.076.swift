import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperatorAddress: Hashable, Sendable, JSON.Coded {
        public var street: String
        @Named("houseNumber")
        public var houseNumber: String
        @Named("postalCode")
        public var postalCode: String
        public var city: String
        public var country: Bol.Retailer.OperatorAddress.Country
        @Named("additionalAddressInfo")
        public var additionalAddressInfo: String?

        public init(street: String, houseNumber: String, postalCode: String, city: String, country: Bol.Retailer.OperatorAddress.Country, additionalAddressInfo: String? = nil) {
            self.street = street
            self.houseNumber = houseNumber
            self.postalCode = postalCode
            self.city = city
            self.country = country
            self.additionalAddressInfo = additionalAddressInfo
        }
    }
}

extension Bol.Retailer.OperatorAddress.Country {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AT": .at
            case "BE": .be
            case "BG": .bg
            case "HR": .hr
            case "CY": .cy
            case "CZ": .cz
            case "DK": .dk
            case "EE": .ee
            case "FI": .fi
            case "FR": .fr
            case "DE": .de
            case "GR": .gr
            case "HU": .hu
            case "IE": .ie
            case "IT": .it
            case "LV": .lv
            case "LT": .lt
            case "LU": .lu
            case "MT": .mt
            case "NL": .nl
            case "PL": .pl
            case "PT": .pt
            case "RO": .ro
            case "SK": .sk
            case "SI": .si
            case "ES": .es
            case "SE": .se
            case "XI": .xi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .at: "AT"
        case .be: "BE"
        case .bg: "BG"
        case .hr: "HR"
        case .cy: "CY"
        case .cz: "CZ"
        case .dk: "DK"
        case .ee: "EE"
        case .fi: "FI"
        case .fr: "FR"
        case .de: "DE"
        case .gr: "GR"
        case .hu: "HU"
        case .ie: "IE"
        case .it: "IT"
        case .lv: "LV"
        case .lt: "LT"
        case .lu: "LU"
        case .mt: "MT"
        case .nl: "NL"
        case .pl: "PL"
        case .pt: "PT"
        case .ro: "RO"
        case .sk: "SK"
        case .si: "SI"
        case .es: "ES"
        case .se: "SE"
        case .xi: "XI"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.OperatorAddress {
    public enum Country: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case at
        case be
        case bg
        case hr
        case cy
        case cz
        case dk
        case ee
        case fi
        case fr
        case de
        case gr
        case hu
        case ie
        case it
        case lv
        case lt
        case lu
        case mt
        case nl
        case pl
        case pt
        case ro
        case sk
        case si
        case es
        case se
        case xi
        case other(String)
    }
}
