import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Countries: Hashable, Sendable, JSON.Coded {
        public var minimum: Double
        @Named("countryCode")
        public var countryCode: String?
        public var maximum: Double?

        public init(minimum: Double, countryCode: String? = nil, maximum: Double? = nil) {
            self.minimum = minimum
            self.countryCode = countryCode
            self.maximum = maximum
        }
    }
}
