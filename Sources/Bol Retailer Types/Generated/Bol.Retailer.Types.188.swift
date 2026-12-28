public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusTransitions: Hashable, Sendable, JSON.Coded {
        public var status: Bol.Retailer.StatusTransitions.Status
        @Named("statusDateTime")
        public var statusDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(status: Bol.Retailer.StatusTransitions.Status, statusDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.status = status
            self.statusDateTime = statusDateTime
        }
    }
}

extension Bol.Retailer.StatusTransitions.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INVOICE_REQUESTED": .invoiceRequested
            case "INVOICE_UPLOADED": .invoiceUploaded
            case "INVOICE_INCORRECT": .invoiceIncorrect
            case "INVOICE_VIRUS_DETECTED": .invoiceVirusDetected
            case "FINISHED": .finished
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invoiceRequested: "INVOICE_REQUESTED"
        case .invoiceUploaded: "INVOICE_UPLOADED"
        case .invoiceIncorrect: "INVOICE_INCORRECT"
        case .invoiceVirusDetected: "INVOICE_VIRUS_DETECTED"
        case .finished: "FINISHED"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.StatusTransitions {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoiceRequested
        case invoiceUploaded
        case invoiceIncorrect
        case invoiceVirusDetected
        case finished
        case other(String)
    }
}
