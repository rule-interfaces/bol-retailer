import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperatorPage: Hashable, Sendable, JSON.Coded {
        @Named("pageSize")
        public var pageSize: Int32
        @Named("pageNumber")
        public var pageNumber: Int32
        @Named("numberOfPages")
        public var numberOfPages: Int32
        @Named("totalCount")
        public var totalCount: Int64

        public init(pageSize: Int32, pageNumber: Int32, numberOfPages: Int32, totalCount: Int64) {
            self.pageSize = pageSize
            self.pageNumber = pageNumber
            self.numberOfPages = numberOfPages
            self.totalCount = totalCount
        }
    }
}
