import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Page: Hashable, Sendable, JSON.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("nextCursor")
        public var nextCursor: String?

        public init(pageSize: Int32? = nil, nextCursor: String? = nil) {
            self.pageSize = pageSize
            self.nextCursor = nextCursor
        }
    }
}
