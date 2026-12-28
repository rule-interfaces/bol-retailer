import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PerformanceIndicators: Hashable, Sendable, JSON.Coded {
        @Named("performanceIndicators")
        public var performanceIndicators: [Bol.Retailer.PerformanceIndicator]

        public init(performanceIndicators: [Bol.Retailer.PerformanceIndicator]) {
            self.performanceIndicators = performanceIndicators
        }
    }
}
