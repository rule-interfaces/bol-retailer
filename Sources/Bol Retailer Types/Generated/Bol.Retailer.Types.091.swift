import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Product: Hashable, Sendable, JSON.Coded {
        @Named("bolProductId")
        public var bolProductId: String?

        public init(bolProductId: String? = nil) {
            self.bolProductId = bolProductId
        }
    }
}
