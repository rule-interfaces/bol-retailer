public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateLoadCarrier: Hashable, Sendable, JSON.Coded {
        public var sscc: String

        public init(sscc: String) {
            self.sscc = sscc
        }
    }
}
