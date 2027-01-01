#if Notifications
    import Bol_Retailer
    import Bol_Retailer_Notifications
    import Byte
    import Coder
    import IETF_RFC_4648
    import JSON
    import Testing

    @Suite struct `Bol.Retailer.Notification Tests` {}

    extension `Bol.Retailer.Notification Tests` {
        static let body = Array(
            #"{"retailerId":1234567,"timestamp":"2026-12-27T12:00:00+01:00","event":{"resource":"PROCESS_STATUS","type":"SUCCESS","resourceId":"1234"}}"#
                .utf8
        )

        static func read(_ bytes: [UInt8]) -> Bol.Retailer.Notification? {
            do throws(JSON.Error) {
                let content = bytes.map(Byte.init(bitPattern:))
                return try Bol.Retailer.Notification.coder.parse(content.span)
            } catch {
                return nil
            }
        }

        static let header =
            #"keyId=0, algorithm="rsa-sha256", signature=ndGVpyw0oCJpgGRCmgyQ5psDVh301aqN3RUpM+kAsqUToNrRwBjB6uW4vhm5jLh/EwEoHmUKubbXE3WALFbqVN6GZtBMQ30lpmIMFmCohN1hTdM1aAiR4Gae+B9yiJblSzhtabawmSw/081QZJiTHupmAYODNKDW6jw4JheKuH9pjJhnCSn7FEA1SoCOAPJ1dVjrcmxMUJR1/flmi3wbd5Ze1r+4gylNg3uiG5qNcNnlQ4vGkG71H5r7UAiCxy6A+c3/ekIDUdT4on3OZA9ILbS/9K1JgYhZjXQdhr3MT/n5TMeblsTaoQao9W6hvbt5r3oSnsJ0lO2Xsn6wu37HCw=="#

        static func keys() throws -> [Bol.Retailer.SignatureKey] {
            [
                Bol.Retailer.SignatureKey(
                    id: "0",
                    publicKey: try IETF.RFC.`4648`.Base64.Bytes(
                        "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAuQBxcCNCSIlIquT5NiCHmgW4Mn6qAfNGvrlJThOY9an++Nn/CNZ/KRgvv9HLdcSdy3m6i3hQmc4CCTBGWUOavABoLH0VWMeGtoGoUxhcxxNxEoVIzK5kVtr/jqeZp+TtrrIITDyV/TU9iFIj1NcTszGUmnfeVwamFYX/2tYdqxlRbxuLrevXhKMASLmyD0a5TMM2P2/42uXX04XBzu9jf1WrR41fpFYr8temDQAWaJB+pb685qAy3mOECx841TjtKDY9t1xqJkS/qho7AenSP5fJblB8mBI9Auw+xcv38tBXuoz4+h9Wwrvw0r0JwbTg4giNqmPIXdw+EXVos3tKYQIDAQAB"
                    )
                )
            ]
        }

        @Test
        func `a signature of the body verifies with its key`() throws {
            let signature = try #require(Bol.Retailer.Notification.Signature(Self.header))
            #expect(signature.keyId == "0")
            #expect(signature.verifies(Self.body, keys: try Self.keys()))
        }

        @Test
        func `a changed body, another id or no key verifies nothing`() throws {
            let signature = try #require(Bol.Retailer.Notification.Signature(Self.header))
            var changed = Self.body
            changed[changed.count - 2] = UInt8(ascii: " ")
            #expect(!signature.verifies(changed, keys: try Self.keys()))
            #expect(!signature.verifies(Self.body, keys: []))
            let other = Bol.Retailer.Notification.Signature(keyId: "1", signature: signature.signature)
            #expect(!other.verifies(Self.body, keys: try Self.keys()))
        }

        @Test(arguments: [
            "", "keyId=0", #"keyId=0, algorithm="rsa-sha1", signature=aGk="#, #"keyId=0, algorithm="rsa-sha256", signature=%%"#,
        ])
        func `a header that is not one is refused`(header: Swift.String) {
            #expect(Bol.Retailer.Notification.Signature(header) == nil)
        }

        @Test
        func `a message is read from a delivery only where its signature verifies`() throws {
            let signature = try #require(Bol.Retailer.Notification.Signature(Self.header))
            let notification = try Bol.Retailer.Notification(Self.body, signed: signature, keys: try Self.keys())
            #expect(notification?.retailer?.identifier == "1234567")
            #expect(try Bol.Retailer.Notification(Self.body, signed: signature, keys: []) == nil)
        }

        @Test
        func `the message is read`() throws {
            let notification = try #require(Self.read(Self.body))
            #expect(notification.retailer?.identifier == "1234567")
            #expect(notification.timestamp?.text == "2026-12-27T12:00:00+01:00")
            #expect(notification.timestamp?.value != nil)
            #expect(notification.event.resource == .processStatus)
            #expect(notification.event.identifier == "1234")
        }

        @Test
        func `a message about an offer names its retailer in a text and its country in the event`() throws {
            let body =
                #"{"retailerId":"7654321","timestamp":"2026-12-27T12:00:00+01:00","event":{"resource":"OFFER_FOR_SALE","type":"FOR_SALE","resourceId":"00000000-0000-4000-8000-000000000001","metadata":{"countryCode":"BE"},"links":[]}}"#
            let notification = try #require(Self.read(Array(body.utf8)))
            #expect(notification.retailer?.identifier == "7654321")
            #expect(notification.event.resource == .offerForSale)
            #expect(notification.event.metadata?.country?.text == "BE")
            #expect(notification.event.metadata?.country?.value != nil)
            #expect(notification.event.links == [])
            #expect(notification.metadata == nil)
        }

        @Test
        func `a retailer is written as the text of its number`() throws {
            let written = try Bol.Retailer.Notification.Retailer.coder.serialize(.init(identifier: "1234567"))
            #expect(Swift.String(decoding: written, as: Swift.UTF8.self) == #""1234567""#)
        }

        @Test
        func `a message about a product names the product and the call that reads the change`() throws {
            let body =
                #"{"retailerId":7654321,"timestamp":"2026-12-27T12:00:00+01:00","event":{"resource":"COMPETING_OFFER","type":"CHANGE","resourceId":"4006381333931"},"metadata":{"BPID":"1","country":"BE","ean":"4006381333931"},"links":[{"url":"https://example.com/offers","method":"GET"}]}"#
            let notification = try #require(Self.read(Array(body.utf8)))
            #expect(notification.event.resource == .competingOffer)
            #expect(notification.metadata?.bpid == "1")
            #expect(notification.metadata?.country?.text == "BE")
            #expect(notification.metadata?.country?.value != nil)
            #expect(notification.metadata?.ean?.text == "4006381333931")
            #expect(notification.metadata?.ean?.value != nil)
            #expect(notification.links == [.init(url: .init(text: "https://example.com/offers"), method: "GET")])
        }
    }
#endif
