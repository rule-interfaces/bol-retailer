import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PerformanceStatus: Hashable, Sendable, JSON.Coded {
        @Named("monitoringSystem")
        public var monitoringSystem: Bol.Retailer.MonitoringSystem?
        public var policy: Bol.Retailer.Policy?
        @Named("qualityScore")
        public var qualityScore: Bol.Retailer.QualityScore?

        public init(monitoringSystem: Bol.Retailer.MonitoringSystem? = nil, policy: Bol.Retailer.Policy? = nil, qualityScore: Bol.Retailer.QualityScore? = nil) {
            self.monitoringSystem = monitoringSystem
            self.policy = policy
            self.qualityScore = qualityScore
        }
    }
}
