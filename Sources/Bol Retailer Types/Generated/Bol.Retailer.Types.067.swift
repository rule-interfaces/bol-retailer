import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CatalogProduct: Hashable, Sendable, JSON.Coded {
        public var published: Bool
        public var gpc: Bol.Retailer.Gpc
        public var attributes: [Bol.Retailer.Attributes]
        public var parties: [Bol.Retailer.Party]
        public var enrichment: Bol.Retailer.Enrichment?
        @Named("audioTracks")
        public var audioTracks: [Bol.Retailer.AudioTracks]?
        public var series: [Bol.Retailer.Serie]?

        public init(
            published: Bool,
            gpc: Bol.Retailer.Gpc,
            attributes: [Bol.Retailer.Attributes],
            parties: [Bol.Retailer.Party],
            enrichment: Bol.Retailer.Enrichment? = nil,
            audioTracks: [Bol.Retailer.AudioTracks]? = nil,
            series: [Bol.Retailer.Serie]? = nil
        ) {
            self.published = published
            self.gpc = gpc
            self.attributes = attributes
            self.parties = parties
            self.enrichment = enrichment
            self.audioTracks = audioTracks
            self.series = series
        }
    }
}
