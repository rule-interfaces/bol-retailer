import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceRequestsResponse: Hashable, Sendable, JSON.Coded {
        @Named("invoiceRequests")
        public var invoiceRequests: [Bol.Retailer.InvoiceRequests]

        public init(invoiceRequests: [Bol.Retailer.InvoiceRequests]) {
            self.invoiceRequests = invoiceRequests
        }
    }
}
