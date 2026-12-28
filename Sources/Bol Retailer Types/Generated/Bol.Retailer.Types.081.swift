import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcessStatusResponse: Hashable, Sendable, JSON.Coded {
        @Named("processStatuses")
        public var processStatuses: [Bol.Retailer.ProcessStatus]

        public init(processStatuses: [Bol.Retailer.ProcessStatus]) {
            self.processStatuses = processStatuses
        }
    }
}
