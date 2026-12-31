#if HTTPClient
    public import Bol_Retailer
    public import HTTP_Client
    public import IETF_RFC_3986

    extension Bol.Retailer {
        public static var origin: IETF.RFC.`3986`.URI {
            IETF.RFC.`3986`.URI(unchecked: "https://api.bol.com")
        }

        public static func demo(over client: HTTP.Client) -> HTTP.Client {
            client.prepared { request throws(HTTP.Client.Error) in
                guard let reference = request.target.reference, let path = reference.firstRange(of: "/retailer/") else {
                    return request
                }
                var address = reference
                address.replaceSubrange(path, with: "/retailer-demo/")
                var request = request
                request.target = .resource(IETF.RFC.`3986`.URI(unchecked: address))
                return request
            }
        }
    }
#endif
