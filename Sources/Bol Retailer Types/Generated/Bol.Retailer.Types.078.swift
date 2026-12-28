import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EconomicOperator: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var address: Bol.Retailer.OperatorAddress
        @Named("contactInformation")
        public var contactInformation: Bol.Retailer.OperatorContact
        @Named("externalReference")
        public var externalReference: String?
        public var status: Bol.Retailer.EconomicOperator.Status?

        public init(
            id: String,
            name: String,
            address: Bol.Retailer.OperatorAddress,
            contactInformation: Bol.Retailer.OperatorContact,
            externalReference: String? = nil,
            status: Bol.Retailer.EconomicOperator.Status? = nil
        ) {
            self.id = id
            self.name = name
            self.address = address
            self.contactInformation = contactInformation
            self.externalReference = externalReference
            self.status = status
        }
    }
}

extension Bol.Retailer.EconomicOperator.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "VALID": .valid
            case "INVALID": .invalid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .valid: "VALID"
        case .invalid: "INVALID"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.EconomicOperator {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case valid
        case invalid
        case other(String)
    }
}
