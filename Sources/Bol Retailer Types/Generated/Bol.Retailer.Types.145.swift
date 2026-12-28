import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gpc: Hashable, Sendable, JSON.Coded {
        @Named("chunkId")
        public var chunkId: String

        public init(chunkId: String) {
            self.chunkId = chunkId
        }
    }
}
