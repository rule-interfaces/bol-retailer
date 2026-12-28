public import Bol_Retailer_Types
public import Byte
public import HTTP
public import HTTP_Router_Reply

extension Bol.Retailer.Path.Retailer {
    public struct Label: Sendable {
        package let contract: BolRetailerContracts.API
        package let shippingLabelId: String
    }
}

extension Bol.Retailer.Path.Retailer {
    public func label(_ shippingLabelId: String) -> Bol.Retailer.Path.Retailer.Label { .init(contract: contract, shippingLabelId: shippingLabelId) }
}

extension Bol.Retailer.Path.Retailer.Label {
    public func get() async throws(Bol.Retailer.Failure) -> [Byte] { try await self.contract.retailer.shippingLabels.get(shippingLabelId: self.shippingLabelId).body }

    public func getReply() async throws(Bol.Retailer.Failure) -> HTTP.Reply.Message<BolRetailerContracts.API.Retailer.ShippingLabels.Reply.GetHeaders, [Byte]> {
        try await self.contract.retailer.shippingLabels.get(shippingLabelId: self.shippingLabelId)
    }
}
