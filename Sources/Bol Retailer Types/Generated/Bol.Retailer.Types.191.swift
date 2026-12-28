import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReducedTransport: Hashable, Sendable, JSON.Coded {
        @Named("transportId")
        public var transportId: String

        public init(transportId: String) {
            self.transportId = transportId
        }
    }
}
