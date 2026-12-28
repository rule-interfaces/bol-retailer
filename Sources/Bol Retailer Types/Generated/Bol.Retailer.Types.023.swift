public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryResponse: Hashable, Sendable, JSON.Coded {
        public var inventory: [Bol.Retailer.Inventory]

        public init(inventory: [Bol.Retailer.Inventory]) {
            self.inventory = inventory
        }
    }
}
