import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadReportValue: Hashable, Sendable, JSON.Coded {
        public var value: String
        @Named("unitId")
        public var unitId: String?

        public init(value: String, unitId: String? = nil) {
            self.value = value
            self.unitId = unitId
        }
    }
}
