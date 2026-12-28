public import Bol_Retailer_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolRetailerContracts.API.Shared {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProcessStatus: ProcessStatus.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BolRetailerContracts.API.Shared.ProcessStatus.Request.GetQuery) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatusResponse
            func create(_ request: BolRetailerContracts.API.Shared.ProcessStatus.Request.Create) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatusResponse
            func get(processStatusId: String) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus
        }
    }
}

extension BolRetailerContracts.API.Shared.ProcessStatus: HTTP.Interface {}

extension BolRetailerContracts.API.Shared.ProcessStatus.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "shared/process-status"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Query.form(BolRetailerContracts.API.Shared.ProcessStatus.Request.GetQuery.self)
    }
}

extension BolRetailerContracts.API.Shared.ProcessStatus.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "shared/process-status"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Body.json(BolRetailerContracts.API.Shared.ProcessStatus.Request.Create.self, type: "application", subtype: "vnd.retailer.v10+json")
    }
}

extension BolRetailerContracts.API.Shared.ProcessStatus.GetProcessStatusId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "shared/process-status"
        \.processStatusId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
    }
}

extension BolRetailerContracts.API.Shared.ProcessStatus {
    public enum Request {}
}

extension BolRetailerContracts.API.Shared.ProcessStatus.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("entity-id")
        public var entityId: String
        @Named("event-type")
        public var eventType: BolRetailerContracts.API.Shared.ProcessStatus.Request.GetQuery.EventType
        public var page: Int32?

        public init(entityId: String, eventType: BolRetailerContracts.API.Shared.ProcessStatus.Request.GetQuery.EventType, page: Int32? = nil) {
            self.entityId = entityId
            self.eventType = eventType
            self.page = page
        }
    }
}

extension BolRetailerContracts.API.Shared.ProcessStatus.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("processStatusQueries")
        public var processStatusQueries: [Bol.Retailer.ProcessStatusId]

        public init(processStatusQueries: [Bol.Retailer.ProcessStatusId]) {
            self.processStatusQueries = processStatusQueries
        }
    }
}

extension BolRetailerContracts.API.Shared.ProcessStatus.Request.GetQuery.EventType {
    public var description: String { rawValue }
}

extension BolRetailerContracts.API.Shared.ProcessStatus.Request.GetQuery {
    public enum EventType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createShipment = "CREATE_SHIPMENT"
        case cancelOrder = "CANCEL_ORDER"
        case changeTransport = "CHANGE_TRANSPORT"
        case handleReturnItem = "HANDLE_RETURN_ITEM"
        case createReturnItem = "CREATE_RETURN_ITEM"
        case createInbound = "CREATE_INBOUND"
        case deleteOffer = "DELETE_OFFER"
        case createOffer = "CREATE_OFFER"
        case updateOffer = "UPDATE_OFFER"
        case updateOfferStock = "UPDATE_OFFER_STOCK"
        case updateOfferPrice = "UPDATE_OFFER_PRICE"
        case createOfferExport = "CREATE_OFFER_EXPORT"
        case unpublishedOfferReport = "UNPUBLISHED_OFFER_REPORT"
        case createProductContent = "CREATE_PRODUCT_CONTENT"
        case createSubscription = "CREATE_SUBSCRIPTION"
        case updateSubscription = "UPDATE_SUBSCRIPTION"
        case deleteSubscription = "DELETE_SUBSCRIPTION"
        case sendSubscriptionTstMsg = "SEND_SUBSCRIPTION_TST_MSG"
        case createShippingLabel = "CREATE_SHIPPING_LABEL"
        case createReplenishment = "CREATE_REPLENISHMENT"
        case updateReplenishment = "UPDATE_REPLENISHMENT"
        case requestProductDestinations = "REQUEST_PRODUCT_DESTINATIONS"
        case createSovSearchTermReport = "CREATE_SOV_SEARCH_TERM_REPORT"
        case createSovCategoryReport = "CREATE_SOV_CATEGORY_REPORT"
        case uploadInvoice = "UPLOAD_INVOICE"
        case createCampaignPerformanceReport = "CREATE_CAMPAIGN_PERFORMANCE_REPORT"
    }
}
