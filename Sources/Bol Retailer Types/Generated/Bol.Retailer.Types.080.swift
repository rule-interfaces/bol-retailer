public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProfilesResponse: Hashable, Sendable, JSON.Coded {
        public var profiles: [Bol.Retailer.Profile]

        public init(profiles: [Bol.Retailer.Profile]) {
            self.profiles = profiles
        }
    }
}
