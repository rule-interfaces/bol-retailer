#if Notifications
    public import Bol_Retailer_Types
    public import IETF_RFC_4648
    public import IETF_RFC_5280
    public import IETF_RFC_8017
    import ISO_8825_1

    extension Bol.Retailer.Notification {
        /// What bol sends beside a notification, as the header `Signature` of a webhook and the attribute of that name
        /// of a Pub/Sub or SQS message: `keyId=0, algorithm="rsa-sha256", signature=<Base64>`.
        @frozen public struct Signature: Hashable, Sendable {
            /// The id of the key that signed, one of `GET /retailer/subscriptions/signature-keys`.
            public var keyId: Swift.String

            public var signature: IETF.RFC.`4648`.Base64.Bytes

            public init(keyId: Swift.String, signature: IETF.RFC.`4648`.Base64.Bytes) {
                self.keyId = keyId
                self.signature = signature
            }
        }
    }

    extension Bol.Retailer.Notification.Signature {
        /// Reads the value of the header. `nil` where a part is missing, the signature is no Base64 or the algorithm is
        /// not `rsa-sha256`.
        public init?(_ header: Swift.String) {
            var keyId: Swift.Substring?
            var signature: Swift.Substring?
            var isRSA = false
            var rest = header[...]
            while !rest.isEmpty {
                let comma = rest.firstIndex(of: ",") ?? rest.endIndex
                let part = rest[..<comma].drop(while: \.isWhitespace)
                rest = rest[comma...].dropFirst()
                guard let equals = part.firstIndex(of: "=") else { return nil }
                var value = part[part.index(after: equals)...]
                if value.count >= 2, value.first == "\"", value.last == "\"" { value = value.dropFirst().dropLast() }
                switch part[..<equals] {
                case "keyId": keyId = value
                case "algorithm": isRSA = value == "rsa-sha256"
                case "signature": signature = value
                default: break
                }
            }
            guard isRSA, let keyId, let signature else { return nil }
            guard let bytes = try? IETF.RFC.`4648`.Base64.Bytes(signature) else { return nil }
            self.init(keyId: Swift.String(keyId), signature: bytes)
        }

        /// Whether one of `keys` with this id signed `body`, the bytes of the message as they arrived. A key that
        /// cannot be read verifies nothing.
        public func verifies(_ body: [UInt8], keys: [Bol.Retailer.SignatureKey]) -> Bool {
            let signed = signature.bytes.map(\.underlying)
            return keys.contains { key in
                guard key.id == keyId, let rsa = Self.key(key.publicKey.bytes.map(\.underlying)) else { return false }
                return IETF.RFC.`8017`.RSASSA.PKCS1(.sha256).verify(signed, for: body, key: rsa)
            }
        }

        /// The RSA key within an X.509 `SubjectPublicKeyInfo`.
        private static func key(_ der: [UInt8]) -> IETF.RFC.`8017`.Key? {
            guard let node = try? ISO.`8825`.`1`.DER.parse(der),
                let info = try? IETF.RFC.`5280`.SubjectPublicKeyInfo(derEncoded: node, withIdentifier: .sequence),
                let within = try? ISO.`8825`.`1`.DER.parse(info.subjectPublicKey.bytes)
            else { return nil }
            return try? IETF.RFC.`8017`.Key(derEncoded: within)
        }
    }
#endif
