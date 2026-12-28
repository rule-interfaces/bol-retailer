import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PriceStarBoundaryLevels: Hashable, Sendable, JSON.Coded {
        public var level: Int32
        @Named("boundaryPrice")
        public var boundaryPrice: Double

        public init(level: Int32, boundaryPrice: Double) {
            self.level = level
            self.boundaryPrice = boundaryPrice
        }
    }
}
