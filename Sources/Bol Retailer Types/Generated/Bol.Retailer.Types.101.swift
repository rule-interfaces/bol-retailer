import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchTermsCountry: Hashable, Sendable, JSON.Coded {
        @Named("countryCode")
        public var countryCode: String
        public var value: Int32

        public init(countryCode: String, value: Int32) {
            self.countryCode = countryCode
            self.value = value
        }
    }
}
