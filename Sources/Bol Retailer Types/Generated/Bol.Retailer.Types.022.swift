import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchTerms: Hashable, Sendable, JSON.Coded {
        @Named("searchTerms")
        public var searchTerms: Bol.Retailer.SearchTerms.SearchTermsValue?

        public init(searchTerms: Bol.Retailer.SearchTerms.SearchTermsValue? = nil) {
            self.searchTerms = searchTerms
        }
    }
}

extension Bol.Retailer.SearchTerms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchTermsValue: Hashable, Sendable, JSON.Coded {
        @Named("searchTerm")
        public var searchTerm: String
        public var type: String
        public var total: Int32
        public var countries: [Bol.Retailer.SearchTermsCountry]
        public var periods: [Bol.Retailer.TotalPeriod]
        @Named("relatedSearchTerms")
        public var relatedSearchTerms: [Bol.Retailer.RelatedSearchTerm]?

        public init(
            searchTerm: String,
            type: String,
            total: Int32,
            countries: [Bol.Retailer.SearchTermsCountry],
            periods: [Bol.Retailer.TotalPeriod],
            relatedSearchTerms: [Bol.Retailer.RelatedSearchTerm]? = nil
        ) {
            self.searchTerm = searchTerm
            self.type = type
            self.total = total
            self.countries = countries
            self.periods = periods
            self.relatedSearchTerms = relatedSearchTerms
        }
    }
}
