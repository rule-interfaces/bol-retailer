import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignatureKey: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Bol.Retailer.SignatureKey.TypeValue
        @Named("publicKey")
        public var publicKey: IETF.RFC.`4648`.Base64.Bytes

        public init(id: String, publicKey: IETF.RFC.`4648`.Base64.Bytes) {
            self.id = id
            self.publicKey = publicKey
            self.type = .rsa
        }

        private init(id: String, type: Bol.Retailer.SignatureKey.TypeValue, publicKey: IETF.RFC.`4648`.Base64.Bytes) {
            self.id = id
            self.type = type
            self.publicKey = publicKey
        }
    }
}

extension Bol.Retailer.SignatureKey.TypeValue {
    public var description: String { rawValue }
}

extension Bol.Retailer.SignatureKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rsa = "RSA"
    }
}
