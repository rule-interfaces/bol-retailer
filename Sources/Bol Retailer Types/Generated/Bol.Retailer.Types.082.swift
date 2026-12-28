import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcessStatusId: Hashable, Sendable, JSON.Coded {
        @Named("processStatusId")
        public var processStatusId: String

        public init(processStatusId: String) {
            self.processStatusId = processStatusId
        }
    }
}
