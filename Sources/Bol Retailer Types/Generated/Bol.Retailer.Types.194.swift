import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Values: Hashable, Sendable, JSON.Coded {
        public var value: String
        @Named("unitId")
        public var unitId: String?
        @Named("valueId")
        public var valueId: String?

        public init(value: String, unitId: String? = nil, valueId: String? = nil) {
            self.value = value
            self.unitId = unitId
            self.valueId = valueId
        }
    }
}
