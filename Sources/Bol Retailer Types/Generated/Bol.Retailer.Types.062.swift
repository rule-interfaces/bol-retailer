import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignatureKeys: Hashable, Sendable, JSON.Coded {
        @Named("signatureKeys")
        public var signatureKeys: [Bol.Retailer.SignatureKey]

        public init(signatureKeys: [Bol.Retailer.SignatureKey]) {
            self.signatureKeys = signatureKeys
        }
    }
}
