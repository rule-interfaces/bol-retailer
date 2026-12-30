#if Notifications
    public import Bol_Retailer_Types
    public import Coder
    public import JSON

    extension Bol.Retailer.Notification {
        @frozen public struct Retailer: Hashable, Sendable {
            public var identifier: Swift.String

            public init(identifier: Swift.String) {
                self.identifier = identifier
            }
        }
    }

    extension Bol.Retailer.Notification.Retailer: JSON.Coded {
        public static var coder: Map<JSON, Self, JSON.Error>.Coder<JSON.Tree> {
            Map.Coder(
                upstream: JSON.Tree(),
                forward: { json throws(JSON.Error) in
                    Self(identifier: json.isNumber ? try Int64(json: json).description : try Swift.String(json: json))
                },
                backward: { retailer throws(JSON.Error) in .string(retailer.identifier) }
            )
        }
    }
#endif
