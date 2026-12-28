public import Coder
import Coder_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_JSON
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromotionProduct: Hashable, Sendable, JSON.Coded {
        public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
        @Named("relevanceScores")
        public var relevanceScores: [Bol.Retailer.RelevanceScore]?
        @Named("maximumPrice")
        public var maximumPrice: Double?

        public init(ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>, relevanceScores: [Bol.Retailer.RelevanceScore]? = nil, maximumPrice: Double? = nil) {
            self.ean = ean
            self.relevanceScores = relevanceScores
            self.maximumPrice = maximumPrice
        }
    }
}
