public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Asset: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var labels: [String]

        public init(url: String, labels: [String]) {
            self.url = url
            self.labels = labels
        }
    }
}
