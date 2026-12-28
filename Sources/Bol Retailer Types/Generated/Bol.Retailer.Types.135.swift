public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Period: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Bol.Retailer.Period.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .week
        }

        private init(id: String, type: Bol.Retailer.Period.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Bol.Retailer.Period.TypeValue {
    public var description: String { rawValue }
}

extension Bol.Retailer.Period {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case week = "WEEK"
    }
}
