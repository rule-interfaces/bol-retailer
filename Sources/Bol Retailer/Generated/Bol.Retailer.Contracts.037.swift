public import Bol_Retailer_Types
public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_Form
import GS1_General_Specifications_Standard_JSON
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
    public struct Replenishments: Replenishments.Interface, Sendable {
        public protocol Interface {
            var deliveryDates: BolRetailerContracts.API.Retailer.Replenishments.DeliveryDates { get }
            var pickupTimeSlots: BolRetailerContracts.API.Retailer.Replenishments.PickupTimeSlots { get }
            var productDestinations: BolRetailerContracts.API.Retailer.Replenishments.ProductDestinations { get }
            var productLabels: BolRetailerContracts.API.Retailer.Replenishments.ProductLabels { get }
            var loadCarrierLabels: BolRetailerContracts.API.Retailer.Replenishments.LoadCarrierLabels { get }
            var pickList: BolRetailerContracts.API.Retailer.Replenishments.PickList { get }
            func get(_ query: BolRetailerContracts.API.Retailer.Replenishments.Request.GetQuery) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ReplenishmentsResponse
            func create(_ request: BolRetailerContracts.API.Retailer.Replenishments.Request.Create) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus
            func get(replenishmentId: String) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ReplenishmentResponse
            func replace(replenishmentId: String, _ request: BolRetailerContracts.API.Retailer.Replenishments.Request.Replace) async throws(Bol.Retailer.Failure) -> Bol.Retailer.ProcessStatus
        }
    }
}

extension BolRetailerContracts.API.Retailer.Replenishments: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Replenishments.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/replenishments"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Query.form(BolRetailerContracts.API.Retailer.Replenishments.Request.GetQuery.self)
    }
}

extension BolRetailerContracts.API.Retailer.Replenishments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "retailer/replenishments"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Replenishments.Request.Create.self, type: "application", subtype: "vnd.retailer.v10+json")
    }
}

extension BolRetailerContracts.API.Retailer.Replenishments.GetReplenishmentId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("retailer/replenishments/delivery-dates")
        "retailer/replenishments"
        \.replenishmentId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
    }
}

extension BolRetailerContracts.API.Retailer.Replenishments.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "retailer/replenishments"
        \.replenishmentId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.Replenishments.Request.Replace.self, type: "application", subtype: "vnd.retailer.v10+json")
    }
}

extension BolRetailerContracts.API.Retailer.Replenishments {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.Replenishments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var reference: String?
        public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>?
        @Named("start-date")
        public var startDate: String?
        @Named("end-date")
        public var endDate: String?
        public var state: [String]?
        public var page: Int32?

        public init(
            reference: String? = nil,
            ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>? = nil,
            startDate: String? = nil,
            endDate: String? = nil,
            state: [String]? = nil,
            page: Int32? = nil
        ) {
            self.reference = reference
            self.ean = ean
            self.startDate = startDate
            self.endDate = endDate
            self.state = state
            self.page = page
        }
    }
}

extension BolRetailerContracts.API.Retailer.Replenishments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var reference: String
        @Named("labelingByBol")
        public var labelingByBol: Bool
        @Named("numberOfLoadCarriers")
        public var numberOfLoadCarriers: Int32
        public var lines: [Bol.Retailer.CreateReplenishmentLine]
        @Named("deliveryInfo")
        public var deliveryInfo: BolRetailerContracts.API.Retailer.Replenishments.Request.Create.DeliveryInfo?
        @Named("pickupAppointment")
        public var pickupAppointment: BolRetailerContracts.API.Retailer.Replenishments.Request.Create.PickupAppointment?

        public init(
            reference: String,
            labelingByBol: Bool,
            numberOfLoadCarriers: Int32,
            lines: [Bol.Retailer.CreateReplenishmentLine],
            deliveryInfo: BolRetailerContracts.API.Retailer.Replenishments.Request.Create.DeliveryInfo? = nil,
            pickupAppointment: BolRetailerContracts.API.Retailer.Replenishments.Request.Create.PickupAppointment? = nil
        ) {
            self.reference = reference
            self.labelingByBol = labelingByBol
            self.numberOfLoadCarriers = numberOfLoadCarriers
            self.lines = lines
            self.deliveryInfo = deliveryInfo
            self.pickupAppointment = pickupAppointment
        }
    }
}

extension BolRetailerContracts.API.Retailer.Replenishments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var state: String?
        @Named("deliveryInfo")
        public var deliveryInfo: BolRetailerContracts.API.Retailer.Replenishments.Request.Replace.DeliveryInfo?
        @Named("numberOfLoadCarriers")
        public var numberOfLoadCarriers: Int32?
        @Named("loadCarriers")
        public var loadCarriers: [Bol.Retailer.UpdateLoadCarrier]?

        public init(
            state: String? = nil,
            deliveryInfo: BolRetailerContracts.API.Retailer.Replenishments.Request.Replace.DeliveryInfo? = nil,
            numberOfLoadCarriers: Int32? = nil,
            loadCarriers: [Bol.Retailer.UpdateLoadCarrier]? = nil
        ) {
            self.state = state
            self.deliveryInfo = deliveryInfo
            self.numberOfLoadCarriers = numberOfLoadCarriers
            self.loadCarriers = loadCarriers
        }
    }
}

extension BolRetailerContracts.API.Retailer.Replenishments.Request.Create.DeliveryInfo.TransporterCode {
    public var description: String { rawValue }
}

extension BolRetailerContracts.API.Retailer.Replenishments.Request.Create.DeliveryInfo {
    public enum TransporterCode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postnlDhlDpdGlsUpsOther = "POSTNL, DHL, DPD, GLS, UPS, OTHER"
    }
}

extension BolRetailerContracts.API.Retailer.Replenishments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryInfo: Hashable, Sendable, JSON.Coded {
        @Named("expectedDeliveryDate")
        public var expectedDeliveryDate: String
        @Named("transporterCode")
        public let transporterCode: BolRetailerContracts.API.Retailer.Replenishments.Request.Create.DeliveryInfo.TransporterCode

        public init(expectedDeliveryDate: String) {
            self.expectedDeliveryDate = expectedDeliveryDate
            self.transporterCode = .postnlDhlDpdGlsUpsOther
        }

        private init(expectedDeliveryDate: String, transporterCode: BolRetailerContracts.API.Retailer.Replenishments.Request.Create.DeliveryInfo.TransporterCode) {
            self.expectedDeliveryDate = expectedDeliveryDate
            self.transporterCode = transporterCode
        }
    }
}

extension BolRetailerContracts.API.Retailer.Replenishments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PickupAppointment: Hashable, Sendable, JSON.Coded {
        public var address: Bol.Retailer.CreateAddress
        @Named("pickupTimeSlot")
        public var pickupTimeSlot: Bol.Retailer.CreatePickupTimeSlot
        @Named("commentToTransporter")
        public var commentToTransporter: String?

        public init(address: Bol.Retailer.CreateAddress, pickupTimeSlot: Bol.Retailer.CreatePickupTimeSlot, commentToTransporter: String? = nil) {
            self.address = address
            self.pickupTimeSlot = pickupTimeSlot
            self.commentToTransporter = commentToTransporter
        }
    }
}

extension BolRetailerContracts.API.Retailer.Replenishments.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryInfo: Hashable, Sendable, JSON.Coded {
        @Named("expectedDeliveryDate")
        public var expectedDeliveryDate: String

        public init(expectedDeliveryDate: String) {
            self.expectedDeliveryDate = expectedDeliveryDate
        }
    }
}
