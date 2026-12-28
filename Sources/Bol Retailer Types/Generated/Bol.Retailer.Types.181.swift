import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Strike: Hashable, Sendable, JSON.Coded {
        public var count: Int32
        public var weeks: [Bol.Retailer.StrikeWeekReason]
        @Named("monitorPeriod")
        public var monitorPeriod: Bol.Retailer.MonitorPeriod

        public init(count: Int32, weeks: [Bol.Retailer.StrikeWeekReason], monitorPeriod: Bol.Retailer.MonitorPeriod) {
            self.count = count
            self.weeks = weeks
            self.monitorPeriod = monitorPeriod
        }
    }
}
