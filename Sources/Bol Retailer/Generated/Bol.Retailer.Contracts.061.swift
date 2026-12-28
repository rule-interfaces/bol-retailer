public import Bol_Retailer_Types
import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BolRetailerContracts.API.Retailer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EconomicOperator: EconomicOperator.Interface, Sendable {
        public protocol Interface {
            func create(_ request: BolRetailerContracts.API.Retailer.EconomicOperator.Request.Create) async throws(Bol.Retailer.Failure) -> Bol.Retailer.EconomicOperator
            func get(id: String) async throws(Bol.Retailer.Failure) -> Bol.Retailer.EconomicOperator
            func replace(id: String, _ request: BolRetailerContracts.API.Retailer.EconomicOperator.Request.Replace) async throws(Bol.Retailer.Failure) -> Bol.Retailer.EconomicOperator
            func delete(id: String) async throws(Bol.Retailer.Failure) -> Bol.Retailer.EconomicOperator
        }
    }
}

extension BolRetailerContracts.API.Retailer.EconomicOperator: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.EconomicOperator.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "retailer/economic-operator"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.economic-operator.v1+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.EconomicOperator.Request.Create.self, type: "application", subtype: "vnd.economic-operator.v1+json")
    }
}

extension BolRetailerContracts.API.Retailer.EconomicOperator.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/economic-operator"
        \.id
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.economic-operator.v1+json"))
    }
}

extension BolRetailerContracts.API.Retailer.EconomicOperator.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "retailer/economic-operator"
        \.id
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.economic-operator.v1+json"))
        HTTP.Body.json(BolRetailerContracts.API.Retailer.EconomicOperator.Request.Replace.self, type: "application", subtype: "vnd.economic-operator.v1+json")
    }
}

extension BolRetailerContracts.API.Retailer.EconomicOperator.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "retailer/economic-operator"
        \.id
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.economic-operator.v1+json"))
    }
}

extension BolRetailerContracts.API.Retailer.EconomicOperator {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.EconomicOperator.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var address: Bol.Retailer.OperatorAddress
        @Named("contactInformation")
        public var contactInformation: Bol.Retailer.OperatorContact
        @Named("externalReference")
        public var externalReference: String?

        public init(name: String, address: Bol.Retailer.OperatorAddress, contactInformation: Bol.Retailer.OperatorContact, externalReference: String? = nil) {
            self.name = name
            self.address = address
            self.contactInformation = contactInformation
            self.externalReference = externalReference
        }
    }
}

extension BolRetailerContracts.API.Retailer.EconomicOperator.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var address: Bol.Retailer.OperatorAddress
        @Named("contactInformation")
        public var contactInformation: Bol.Retailer.OperatorContact
        @Named("externalReference")
        public var externalReference: String?

        public init(name: String, address: Bol.Retailer.OperatorAddress, contactInformation: Bol.Retailer.OperatorContact, externalReference: String? = nil) {
            self.name = name
            self.address = address
            self.contactInformation = contactInformation
            self.externalReference = externalReference
        }
    }
}
