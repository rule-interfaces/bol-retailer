import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferInsightsCountry: Hashable, Sendable, JSON.Coded {
        @Named("countryCode")
        public var countryCode: String
        public var value: Double

        public init(countryCode: String, value: Double) {
            self.countryCode = countryCode
            self.value = value
        }
    }
}
