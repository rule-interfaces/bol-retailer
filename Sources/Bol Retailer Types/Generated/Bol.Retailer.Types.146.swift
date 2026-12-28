public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Enrichment: Hashable, Sendable, JSON.Coded {
        public var status: Int32

        public init(status: Int32) {
            self.status = status
        }
    }
}
