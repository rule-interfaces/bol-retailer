#if HTTPClient
    import Bol_Retailer
    import Bol_Retailer_HTTP_Client
    import Byte
    import Clock_Concurrency
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_6749
    import IETF_RFC_9110
    import Testing
    import Time

    @Suite struct `Bol.Retailer.API Tests` {}

    extension `Bol.Retailer.API Tests` {
        struct Asked: Sendable {
            var method: Swift.String
            var address: Swift.String
            var accept: [Swift.String]
            var contentType: [Swift.String]
            var authorization: [Swift.String]
            var body: Swift.String
        }

        actor Desk {
            private(set) var asked: [Asked] = []
            private var statuses: [Swift.String] = []

            init(statuses: [Swift.String] = []) {
                self.statuses = statuses
            }

            func answer(_ request: IETF.RFC.`9110`.Message.Request<[Byte]>) -> IETF.RFC.`9110`.Message.Response<[Byte]> {
                let address = request.target.reference ?? ""
                let body = Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                asked.append(
                    Asked(
                        method: request.method.rawValue,
                        address: address,
                        accept: request.headers[.accept].map(\.text),
                        contentType: request.headers[.contentType].map(\.text),
                        authorization: request.headers[.authorization].map(\.text),
                        body: body
                    )
                )
                var reply = "{}"
                if address.hasPrefix("https://login.bol.com/token") {
                    reply = #"{"access_token":"token","token_type":"Bearer","expires_in":299,"scope":"retailer"}"#
                } else if address.contains("/shared/process-status/"), !statuses.isEmpty {
                    reply = Self.status(statuses.removeFirst())
                }
                return .init(status: .ok, content: reply.utf8.map(Byte.init(bitPattern:)))
            }

            var calls: [Asked] { asked.filter { !$0.address.hasPrefix("https://login.bol.com/") } }

            static func status(_ status: Swift.String) -> Swift.String {
                #"{"processStatusId":"1","eventType":"CREATE_SHIPMENT","description":"d","status":"\#(status)","createTimestamp":"2018-11-14T09:34:41+01:00"}"#
            }
        }

        static func client(_ desk: Desk, at origin: IETF.RFC.`3986`.URI = Bol.Retailer.origin) throws -> Bol.Retailer.Path {
            let network = HTTP.Client.answered { request in await desk.answer(request) }
            let client = try Bol.Retailer.client(
                at: origin,
                identifier: try .init("client"),
                secret: try .init("secret"),
                over: network,
                wall: Clock.Wall(fixed: Time.Instant(secondsSinceUnixEpoch: 0))
            )
            return Bol.Retailer.Path(Bol.Retailer.API(over: client))
        }

        @Test
        func `a whole request has the method, the address, the token, the media type and the body`() async throws {
            let desk = Desk()
            let api = try Self.client(desk)

            do { _ = try await api.retailer.subscriptions.cleanup.create(removalTokens: ["a"]) } catch {}

            let asked = try #require(await desk.calls.first)
            #expect(asked.method == "POST")
            #expect(asked.address == "https://api.bol.com/retailer/subscriptions/cleanup")
            #expect(asked.authorization == ["Bearer token"])
            #expect(asked.contentType == ["application/vnd.subscriptions.v11+json"])
            #expect(asked.accept == ["application/vnd.subscriptions.v11+json"])
            #expect(asked.body == #"{"removalTokens":["a"]}"#)
        }

        @available(*, deprecated)
        @Test
        func `each call asks in the media type of the file it comes from`() async throws {
            let desk = Desk()
            let api = try Self.client(desk)

            do { _ = try await api.retailer.orders.get() } catch {}
            do { _ = try await api.retailer.offers.get() } catch {}
            do { _ = try await api.retailer.economicOperators.get() } catch {}
            do { _ = try await api.retailer.deliveryPromise.profiles.get() } catch {}
            do { _ = try await api.retailer.whiteSpots.export.get() } catch {}
            do { _ = try await api.retailer.label("1").get() } catch {}
            do { _ = try await api.retailer.offers.export("1").get() } catch {}
            do { _ = try await api.retailer.invoice("1").pdf() } catch {}
            do { _ = try await api.retailer.invoice("1").specification.spreadsheet() } catch {}

            let accept = await desk.calls.map(\.accept)
            #expect(
                accept == [
                    ["application/vnd.retailer.v10+json"],
                    ["application/vnd.retailer.v11+json"],
                    ["application/vnd.economic-operator.v1+json"],
                    ["application/vnd.delivery-promise.v1+json"],
                    ["application/vnd.retailer.v1+octet-stream"],
                    ["application/vnd.retailer.v10+pdf"],
                    ["application/vnd.retailer.v10+csv"],
                    ["application/vnd.retailer.v10+pdf"],
                    ["application/vnd.retailer.v10+openxmlformats-officedocument.spreadsheetml.sheet"],
                ]
            )
        }

        @Test
        func `the demo environment has the same calls under its own path`() async throws {
            let desk = Desk()
            let api = try Self.client(desk, at: Bol.Retailer.demo)

            do { _ = try await api.retailer.orders.get() } catch {}
            do { _ = try await api.shared.processStatus("1").get() } catch {}

            #expect(
                await desk.calls.map(\.address) == [
                    "https://api.bol.com/retailer-demo/orders",
                    "https://api.bol.com/shared/process-status/1",
                ]
            )
            #expect(await desk.calls.map(\.authorization) == [["Bearer token"], ["Bearer token"]])
        }

        @Test
        func `a process is asked about until it succeeds`() async throws {
            let desk = Desk(statuses: ["PENDING", "SUCCESS"])
            let api = try Self.client(desk)
            let clock = Clock.Immediate()
            let started = Bol.Retailer.ProcessStatus.pending(id: "1")

            let outcome = try await api.follow(started, every: .seconds(2), for: .seconds(60), clock: clock)

            guard case .succeeded(let status) = outcome else {
                Issue.record("not succeeded")
                return
            }
            #expect(status.processStatusId == "1")
            #expect(await desk.calls.count == 2)
        }

        @Test
        func `a process that does not end in time is left pending`() async throws {
            let desk = Desk(statuses: ["PENDING", "PENDING"])
            let api = try Self.client(desk)
            let clock = Clock.Immediate()
            let started = Bol.Retailer.ProcessStatus.pending(id: "1")

            let outcome = try await api.follow(started, every: .seconds(2), for: .seconds(4), clock: clock)

            guard case .pending = outcome else {
                Issue.record("not pending")
                return
            }
            #expect(await desk.calls.count == 2)
        }
    }

    extension Bol.Retailer.ProcessStatus {
        fileprivate static func pending(id: Swift.String) -> Self {
            .init(
                eventType: "CREATE_SHIPMENT",
                description: "d",
                status: .pending,
                createTimestamp: .init(text: "2018-11-14T09:34:41+01:00"),
                processStatusId: id
            )
        }
    }
#endif
