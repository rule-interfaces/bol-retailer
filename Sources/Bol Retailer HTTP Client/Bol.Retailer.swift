#if HTTPClient
    public import Bol_Retailer
    public import Clock_Concurrency
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_6749
    import IETF_RFC_9207
    public import OAuth

    extension Bol.Retailer {
        public static var origin: IETF.RFC.`3986`.URI {
            IETF.RFC.`3986`.URI(unchecked: "https://api.bol.com")
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI = Bol.Retailer.origin,
            identifier: IETF.RFC.`6749`.Client.Identifier,
            secret: IETF.RFC.`6749`.Client.Secret,
            over client: HTTP.Client,
            wall: Clock.Wall
        ) throws(OAuth.Error) -> HTTP.Client {
            let credential = OAuth.Credential(
                grantedBy: OAuth.Server(try Self.login(), over: client, wall: wall),
                to: OAuth.Client(identifier, authentication: .basic(OAuth.Hidden(secret))),
                in: OAuth.Store.Memory()
            )
            return client.origin(origin).authorized(by: credential)
        }

        static func login() throws(OAuth.Error) -> OAuth.Server.Metadata {
            let issuer: IETF.RFC.`9207`.Issuer
            do throws(IETF.RFC.`6749`.Error) {
                issuer = try IETF.RFC.`9207`.Issuer("https://login.bol.com")
            } catch {
                throw .issuer
            }
            return OAuth.Server.Metadata(
                issuer: issuer,
                token: try OAuth.Endpoint(IETF.RFC.`3986`.URI(unchecked: "https://login.bol.com/token"))
            )
        }
    }
#endif
