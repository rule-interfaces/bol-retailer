public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Party: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var role: String

        public init(name: String, type: String, role: String) {
            self.name = name
            self.type = type
            self.role = role
        }
    }
}
