import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LabelPrice: Hashable, Sendable, JSON.Coded {
        @Named("totalPrice")
        public var totalPrice: Double

        public init(totalPrice: Double) {
            self.totalPrice = totalPrice
        }
    }
}
