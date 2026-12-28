import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperatorContact: Hashable, Sendable, JSON.Coded {
        @Named("emailAddress")
        public var emailAddress: String
        @Named("phoneNumber")
        public var phoneNumber: String

        public init(emailAddress: String, phoneNumber: String) {
            self.emailAddress = emailAddress
            self.phoneNumber = phoneNumber
        }
    }
}
