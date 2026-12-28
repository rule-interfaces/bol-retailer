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
import JSON

extension BolRetailerContracts.API.Retailer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EconomicOperators: EconomicOperators.Interface, Sendable {
        public protocol Interface {
            func get(_ query: BolRetailerContracts.API.Retailer.EconomicOperators.Request.GetQuery) async throws(Bol.Retailer.Failure) -> Bol.Retailer.EconomicOperatorsPage
        }
    }
}

extension BolRetailerContracts.API.Retailer.EconomicOperators: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.EconomicOperators.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/economic-operators"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.economic-operator.v1+json"))
        HTTP.Query.form(BolRetailerContracts.API.Retailer.EconomicOperators.Request.GetQuery.self)
    }
}

extension BolRetailerContracts.API.Retailer.EconomicOperators {
    public enum Request {}
}

extension BolRetailerContracts.API.Retailer.EconomicOperators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var page: Int32?
        @Named("page-size")
        public var pageSize: Int32?

        public init(name: String? = nil, page: Int32? = nil, pageSize: Int32? = nil) {
            self.name = name
            self.page = page
            self.pageSize = pageSize
        }
    }
}
