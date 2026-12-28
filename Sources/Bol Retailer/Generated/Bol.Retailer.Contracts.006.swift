public import Bol_Retailer_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_Form
import GS1_General_Specifications_Standard_JSON
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension BolRetailerContracts.API.Retailer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Offers: Offers.Interface, Sendable {
        public protocol Interface {
            var notForSaleReasons: BolRetailerContracts.API.Retailer.Offers.NotForSaleReasons { get }
            var export: BolRetailerContracts.API.Retailer.Offers.Export { get }
            var unpublished: BolRetailerContracts.API.Retailer.Offers.Unpublished { get }
            var price: BolRetailerContracts.API.Retailer.Offers.Price { get }
            var stock: BolRetailerContracts.API.Retailer.Offers.Stock { get }
            func get(_ query: BolRetailerContracts.API.Retailer.Offers.Request.GetQuery) async throws(Bol.Retailer.Failure) -> Bol.Retailer.OfferListResponse
            func create(_ request: BolRetailerContracts.API.Retailer.Offers.Request.Create) async throws(Bol.Retailer.Failure) -> Bol.Retailer.RetailerOffer
            func get(offerId: String) async throws(Bol.Retailer.Failure) -> Bol.Retailer.OfferResponse
            func replace(offerId: String, _ request: BolRetailerContracts.API.Retailer.Offers.Request.Replace) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus
            func update(offerId: String, _ request: BolRetailerContracts.API.Retailer.Offers.Request.Update) async throws(Bol.Retailer.Failure) -> JSON
            func delete(offerId: String) async throws(Bol.Retailer.Failure) -> JSON
        }
    }
}

extension BolRetailerContracts.API.Retailer.Offers: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Offers.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/offers"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v11+json"))
        HTTP.Query.form(BolRetailerContracts.API.Retailer.Offers.Request.GetQuery.self)
    }
}

extension BolRetailerContracts.API.Retailer.Offers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "retailer/offers"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v11+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Offers.Request.Create.self, type: "application", subtype: "vnd.retailer.v11+json")
    }
}

extension BolRetailerContracts.API.Retailer.Offers.GetOfferId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/offers"
        \.offerId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v11+json"))
    }
}

extension BolRetailerContracts.API.Retailer.Offers.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "retailer/offers"
        \.offerId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Offers.Request.Replace.self, type: "application", subtype: "vnd.retailer.v10+json")
    }
}

extension BolRetailerContracts.API.Retailer.Offers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "retailer/offers"
        \.offerId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v11+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Offers.Request.Update.self, type: "application", subtype: "vnd.retailer.v11+json")
    }
}

extension BolRetailerContracts.API.Retailer.Offers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "retailer/offers"
        \.offerId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v11+json"))
    }
}

extension BolRetailerContracts.API.Retailer.Offers {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Offers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("offer-ids")
        public var offerIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var eans: [String]?
        public var reference: String?
        @Named("for-sale")
        public var forSale: Bool?
        @Named("last-modified-date-time")
        public var lastModifiedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("page-size")
        public var pageSize: Int32?
        public var cursor: String?

        public init(
            offerIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            eans: [String]? = nil,
            reference: String? = nil,
            forSale: Bool? = nil,
            lastModifiedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pageSize: Int32? = nil,
            cursor: String? = nil
        ) {
            self.offerIds = offerIds
            self.eans = eans
            self.reference = reference
            self.forSale = forSale
            self.lastModifiedDateTime = lastModifiedDateTime
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}

extension BolRetailerContracts.API.Retailer.Offers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
        public var condition: Bol.Retailer.Condition
        public var pricing: Bol.Retailer.Pricing
        public var fulfilment: Bol.Retailer.Fulfilment
        @Named("unknownProductTitle")
        public var unknownProductTitle: String?
        @Named("economicOperatorId")
        public var economicOperatorId: String?
        public var reference: String?
        @Named("onHoldByRetailer")
        public var onHoldByRetailer: Bool?
        @Named("countryAvailabilities")
        public var countryAvailabilities: [Bol.Retailer.CreateCountryAvailability]?
        public var stock: Bol.Retailer.CreateStock?

        public init(
            ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>,
            condition: Bol.Retailer.Condition,
            pricing: Bol.Retailer.Pricing,
            fulfilment: Bol.Retailer.Fulfilment,
            unknownProductTitle: String? = nil,
            economicOperatorId: String? = nil,
            reference: String? = nil,
            onHoldByRetailer: Bool? = nil,
            countryAvailabilities: [Bol.Retailer.CreateCountryAvailability]? = nil,
            stock: Bol.Retailer.CreateStock? = nil
        ) {
            self.ean = ean
            self.condition = condition
            self.pricing = pricing
            self.fulfilment = fulfilment
            self.unknownProductTitle = unknownProductTitle
            self.economicOperatorId = economicOperatorId
            self.reference = reference
            self.onHoldByRetailer = onHoldByRetailer
            self.countryAvailabilities = countryAvailabilities
            self.stock = stock
        }
    }
}

extension BolRetailerContracts.API.Retailer.Offers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("economicOperatorId")
        public var economicOperatorId: String?
        public var reference: String?
        @Named("onHoldByRetailer")
        public var onHoldByRetailer: Bool?
        @Named("unknownProductTitle")
        public var unknownProductTitle: String?
        public var fulfilment: BolRetailerContracts.API.Retailer.Offers.Request.Replace.Fulfilment?

        public init(
            economicOperatorId: String? = nil,
            reference: String? = nil,
            onHoldByRetailer: Bool? = nil,
            unknownProductTitle: String? = nil,
            fulfilment: BolRetailerContracts.API.Retailer.Offers.Request.Replace.Fulfilment? = nil
        ) {
            self.economicOperatorId = economicOperatorId
            self.reference = reference
            self.onHoldByRetailer = onHoldByRetailer
            self.unknownProductTitle = unknownProductTitle
            self.fulfilment = fulfilment
        }
    }
}

extension BolRetailerContracts.API.Retailer.Offers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("unknownProductTitle")
        public var unknownProductTitle: String?
        @Named("economicOperatorId")
        public var economicOperatorId: String?
        @Named("onHoldByRetailer")
        public var onHoldByRetailer: Bool?
        public var reference: String?
        @Named("countryAvailabilities")
        public var countryAvailabilities: [Bol.Retailer.CreateCountryAvailability]?
        public var pricing: Bol.Retailer.Pricing?
        public var fulfilment: Bol.Retailer.Fulfilment?
        public var stock: Bol.Retailer.UpdateStock?

        public init(
            unknownProductTitle: String? = nil,
            economicOperatorId: String? = nil,
            onHoldByRetailer: Bool? = nil,
            reference: String? = nil,
            countryAvailabilities: [Bol.Retailer.CreateCountryAvailability]? = nil,
            pricing: Bol.Retailer.Pricing? = nil,
            fulfilment: Bol.Retailer.Fulfilment? = nil,
            stock: Bol.Retailer.UpdateStock? = nil
        ) {
            self.unknownProductTitle = unknownProductTitle
            self.economicOperatorId = economicOperatorId
            self.onHoldByRetailer = onHoldByRetailer
            self.reference = reference
            self.countryAvailabilities = countryAvailabilities
            self.pricing = pricing
            self.fulfilment = fulfilment
            self.stock = stock
        }
    }
}

extension BolRetailerContracts.API.Retailer.Offers.Request.Replace.Fulfilment.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FBR": .fbr
            case "FBB": .fbb
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fbr: "FBR"
        case .fbb: "FBB"
        case .other(let value): value
        }
    }
}

extension BolRetailerContracts.API.Retailer.Offers.Request.Replace.Fulfilment.DeliveryCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "24uurs-23": ._24Uurs23
            case "24uurs-22": ._24Uurs22
            case "24uurs-21": ._24Uurs21
            case "24uurs-20": ._24Uurs20
            case "24uurs-19": ._24Uurs19
            case "24uurs-18": ._24Uurs18
            case "24uurs-17": ._24Uurs17
            case "24uurs-16": ._24Uurs16
            case "24uurs-15": ._24Uurs15
            case "24uurs-14": ._24Uurs14
            case "24uurs-13": ._24Uurs13
            case "24uurs-12": ._24Uurs12
            case "1-2d": ._12D
            case "2-3d": ._23D
            case "3-5d": ._35D
            case "4-8d": ._48D
            case "1-8d": ._18D
            case "MijnLeverbelofte": .mijnLeverbelofte
            case "VVB": .vvb
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._24Uurs23: "24uurs-23"
        case ._24Uurs22: "24uurs-22"
        case ._24Uurs21: "24uurs-21"
        case ._24Uurs20: "24uurs-20"
        case ._24Uurs19: "24uurs-19"
        case ._24Uurs18: "24uurs-18"
        case ._24Uurs17: "24uurs-17"
        case ._24Uurs16: "24uurs-16"
        case ._24Uurs15: "24uurs-15"
        case ._24Uurs14: "24uurs-14"
        case ._24Uurs13: "24uurs-13"
        case ._24Uurs12: "24uurs-12"
        case ._12D: "1-2d"
        case ._23D: "2-3d"
        case ._35D: "3-5d"
        case ._48D: "4-8d"
        case ._18D: "1-8d"
        case .mijnLeverbelofte: "MijnLeverbelofte"
        case .vvb: "VVB"
        case .other(let value): value
        }
    }
}

extension BolRetailerContracts.API.Retailer.Offers.Request.Replace.Fulfilment {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fbr
        case fbb
        case other(String)
    }
}

extension BolRetailerContracts.API.Retailer.Offers.Request.Replace.Fulfilment {
    public enum DeliveryCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _24Uurs23
        case _24Uurs22
        case _24Uurs21
        case _24Uurs20
        case _24Uurs19
        case _24Uurs18
        case _24Uurs17
        case _24Uurs16
        case _24Uurs15
        case _24Uurs14
        case _24Uurs13
        case _24Uurs12
        case _12D
        case _23D
        case _35D
        case _48D
        case _18D
        case mijnLeverbelofte
        case vvb
        case other(String)
    }
}

extension BolRetailerContracts.API.Retailer.Offers.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fulfilment: Hashable, Sendable, JSON.Coded {
        public var method: BolRetailerContracts.API.Retailer.Offers.Request.Replace.Fulfilment.Method?
        @Named("deliveryCode")
        public var deliveryCode: BolRetailerContracts.API.Retailer.Offers.Request.Replace.Fulfilment.DeliveryCode?
        @Named("profileId")
        public var profileId: String?

        public init(
            method: BolRetailerContracts.API.Retailer.Offers.Request.Replace.Fulfilment.Method? = nil,
            deliveryCode: BolRetailerContracts.API.Retailer.Offers.Request.Replace.Fulfilment.DeliveryCode? = nil,
            profileId: String? = nil
        ) {
            self.method = method
            self.deliveryCode = deliveryCode
            self.profileId = profileId
        }
    }
}
