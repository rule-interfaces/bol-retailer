public import Bol_Retailer_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BolRetailerContracts.API.Retailer.Content {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UploadReport: UploadReport.Interface, Sendable {
        public protocol Interface {
            func get(uploadId: String) async throws(Bol.Retailer.Failure) -> Bol.Retailer.UploadReportResponse
        }
    }
}

extension BolRetailerContracts.API.Retailer.Content.UploadReport: HTTP.Interface {}

extension BolRetailerContracts.API.Retailer.Content.UploadReport.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "retailer/content/upload-report"
        \.uploadId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.retailer.v10+json"))
    }
}
