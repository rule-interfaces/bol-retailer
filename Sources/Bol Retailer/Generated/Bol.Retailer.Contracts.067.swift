public import HTTP
public import HTTP_Router_Interface
public import Interface

extension BolRetailerContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Retailer: Retailer.Interface, Sendable {
        public protocol Interface {
            var offers: BolRetailerContracts.API.Retailer.Offers { get }
            var commission: BolRetailerContracts.API.Retailer.Commission { get }
            var commissions: BolRetailerContracts.API.Retailer.Commissions { get }
            var insights: BolRetailerContracts.API.Retailer.Insights { get }
            var inventory: BolRetailerContracts.API.Retailer.Inventory { get }
            var invoices: BolRetailerContracts.API.Retailer.Invoices { get }
            var orders: BolRetailerContracts.API.Retailer.Orders { get }
            var products: BolRetailerContracts.API.Retailer.Products { get }
            var replenishments: BolRetailerContracts.API.Retailer.Replenishments { get }
            var retailers: BolRetailerContracts.API.Retailer.Retailers { get }
            var returns: BolRetailerContracts.API.Retailer.Returns { get }
            var shipments: BolRetailerContracts.API.Retailer.Shipments { get }
            var shippingLabels: BolRetailerContracts.API.Retailer.ShippingLabels { get }
            var subscriptions: BolRetailerContracts.API.Retailer.Subscriptions { get }
            var transports: BolRetailerContracts.API.Retailer.Transports { get }
            var content: BolRetailerContracts.API.Retailer.Content { get }
            var promotions: BolRetailerContracts.API.Retailer.Promotions { get }
            var economicOperator: BolRetailerContracts.API.Retailer.EconomicOperator { get }
            var economicOperators: BolRetailerContracts.API.Retailer.EconomicOperators { get }
            var deliveryPromise: BolRetailerContracts.API.Retailer.DeliveryPromise { get }
            var whiteSpots: BolRetailerContracts.API.Retailer.WhiteSpots { get }
        }
    }
}

extension BolRetailerContracts.API.Retailer: HTTP.Interface {}
