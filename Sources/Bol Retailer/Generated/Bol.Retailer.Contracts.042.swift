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

extension BolRetailerContracts.API.Retailer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Returns: Returns.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BolRetailerContracts.API.Retailer.Returns.Request.GetQuery) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ReturnsResponse
            func create(_ request: BolRetailerContracts.API.Retailer.Returns.Request.Create) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus
            func get(returnId: String) async throws(Bol.Retailer.Failure) -> Bol.Retailer.Return
            func handle(returnId: String, _ request: BolRetailerContracts.API.Retailer.Returns.Request.Handle) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus
        }
    }
}

extension BolRetailerContracts.API.Retailer.Returns: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Returns.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/returns"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Query.form(BolRetailerContracts.API.Retailer.Returns.Request.GetQuery.self)
    }
}

extension BolRetailerContracts.API.Retailer.Returns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "retailer/returns"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Returns.Request.Create.self)
    }
}

extension BolRetailerContracts.API.Retailer.Returns.GetReturnId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/returns"
        \.returnId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
    }
}

extension BolRetailerContracts.API.Retailer.Returns.Handle: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "retailer/returns"
        \.returnId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Returns.Request.Handle.self, type: "application", subtype: "vnd.retailer.v10+json")
    }
}

extension BolRetailerContracts.API.Retailer.Returns {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Returns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var page: Int32?
        public var handled: Bool?
        @Named("fulfilment-method")
        public var fulfilmentMethod: BolRetailerContracts.API.Retailer.Returns.Request.GetQuery.FulfilmentMethod?

        public init(page: Int32? = nil, handled: Bool? = nil, fulfilmentMethod: BolRetailerContracts.API.Retailer.Returns.Request.GetQuery.FulfilmentMethod? = nil) {
            self.page = page
            self.handled = handled
            self.fulfilmentMethod = fulfilmentMethod
        }
    }
}

extension BolRetailerContracts.API.Retailer.Returns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("orderItemId")
        public var orderItemId: String
        @Named("quantityReturned")
        public var quantityReturned: Int32
        @Named("handlingResult")
        public var handlingResult: BolRetailerContracts.API.Retailer.Returns.Request.Create.HandlingResult

        public init(orderItemId: String, quantityReturned: Int32, handlingResult: BolRetailerContracts.API.Retailer.Returns.Request.Create.HandlingResult) {
            self.orderItemId = orderItemId
            self.quantityReturned = quantityReturned
            self.handlingResult = handlingResult
        }
    }
}

extension BolRetailerContracts.API.Retailer.Returns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Handle: Hashable, Sendable, JSON.Coded {
        @Named("handlingResult")
        public var handlingResult: BolRetailerContracts.API.Retailer.Returns.Request.Handle.HandlingResult?
        @Named("quantityReturned")
        public var quantityReturned: Int32?

        public init(handlingResult: BolRetailerContracts.API.Retailer.Returns.Request.Handle.HandlingResult? = nil, quantityReturned: Int32? = nil) {
            self.handlingResult = handlingResult
            self.quantityReturned = quantityReturned
        }
    }
}

extension BolRetailerContracts.API.Retailer.Returns.Request.GetQuery.FulfilmentMethod {
    public var description: String { rawValue }
}

extension BolRetailerContracts.API.Retailer.Returns.Request.GetQuery {
    public enum FulfilmentMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fbr = "FBR"
        case fbb = "FBB"
    }
}

extension BolRetailerContracts.API.Retailer.Returns.Request.Create.HandlingResult {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RETURN_RECEIVED": .returnReceived
            case "EXCHANGE_PRODUCT": .exchangeProduct
            case "RETURN_DOES_NOT_MEET_CONDITIONS": .returnDoesNotMeetConditions
            case "REPAIR_PRODUCT": .repairProduct
            case "CUSTOMER_KEEPS_PRODUCT_PAID": .customerKeepsProductPaid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .returnReceived: "RETURN_RECEIVED"
        case .exchangeProduct: "EXCHANGE_PRODUCT"
        case .returnDoesNotMeetConditions: "RETURN_DOES_NOT_MEET_CONDITIONS"
        case .repairProduct: "REPAIR_PRODUCT"
        case .customerKeepsProductPaid: "CUSTOMER_KEEPS_PRODUCT_PAID"
        case .other(let value): value
        }
    }
}

extension BolRetailerContracts.API.Retailer.Returns.Request.Create {
    public enum HandlingResult: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case returnReceived
        case exchangeProduct
        case returnDoesNotMeetConditions
        case repairProduct
        case customerKeepsProductPaid
        case other(String)
    }
}

extension BolRetailerContracts.API.Retailer.Returns.Request.Handle.HandlingResult {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RETURN_RECEIVED": .returnReceived
            case "EXCHANGE_PRODUCT": .exchangeProduct
            case "RETURN_DOES_NOT_MEET_CONDITIONS": .returnDoesNotMeetConditions
            case "REPAIR_PRODUCT": .repairProduct
            case "CUSTOMER_KEEPS_PRODUCT_PAID": .customerKeepsProductPaid
            case "STILL_APPROVED": .stillApproved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .returnReceived: "RETURN_RECEIVED"
        case .exchangeProduct: "EXCHANGE_PRODUCT"
        case .returnDoesNotMeetConditions: "RETURN_DOES_NOT_MEET_CONDITIONS"
        case .repairProduct: "REPAIR_PRODUCT"
        case .customerKeepsProductPaid: "CUSTOMER_KEEPS_PRODUCT_PAID"
        case .stillApproved: "STILL_APPROVED"
        case .other(let value): value
        }
    }
}

extension BolRetailerContracts.API.Retailer.Returns.Request.Handle {
    public enum HandlingResult: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case returnReceived
        case exchangeProduct
        case returnDoesNotMeetConditions
        case repairProduct
        case customerKeepsProductPaid
        case stillApproved
        case other(String)
    }
}
