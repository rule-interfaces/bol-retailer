import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorPeriod: Hashable, Sendable, JSON.Coded {
        @Named("startWeek")
        public var startWeek: String
        @Named("endWeek")
        public var endWeek: String

        public init(startWeek: String, endWeek: String) {
            self.startWeek = startWeek
            self.endWeek = endWeek
        }
    }
}
