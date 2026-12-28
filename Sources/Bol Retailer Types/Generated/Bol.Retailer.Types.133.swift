import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaScore: Hashable, Sendable, JSON.Coded {
        public var numerator: Int32
        public var denominator: Int32
        public var value: Double
        @Named("distanceToNorm")
        public var distanceToNorm: Double
        @Named("conformsToNorm")
        public var conformsToNorm: Bool

        public init(numerator: Int32, denominator: Int32, value: Double, distanceToNorm: Double, conformsToNorm: Bool) {
            self.numerator = numerator
            self.denominator = denominator
            self.value = value
            self.distanceToNorm = distanceToNorm
            self.conformsToNorm = conformsToNorm
        }
    }
}
