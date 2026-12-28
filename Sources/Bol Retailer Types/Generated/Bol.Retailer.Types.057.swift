public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentsResponse: Hashable, Sendable, JSON.Coded {
        public var shipments: [Bol.Retailer.ReducedShipment]

        public init(shipments: [Bol.Retailer.ReducedShipment]) {
            self.shipments = shipments
        }
    }
}
