public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcessStatus: Hashable, Sendable, JSON.Coded {
        @Named("eventType")
        public var eventType: String
        public var description: String
        public var status: Bol.Retailer.ProcessStatus.Status
        @Named("createTimestamp")
        public var createTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("processStatusId")
        public var processStatusId: String?
        @Named("entityId")
        public var entityId: String?
        @Named("errorMessage")
        public var errorMessage: String?
        public var links: [Bol.Retailer.Link]?

        public init(
            eventType: String,
            description: String,
            status: Bol.Retailer.ProcessStatus.Status,
            createTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            processStatusId: String? = nil,
            entityId: String? = nil,
            errorMessage: String? = nil,
            links: [Bol.Retailer.Link]? = nil
        ) {
            self.eventType = eventType
            self.description = description
            self.status = status
            self.createTimestamp = createTimestamp
            self.processStatusId = processStatusId
            self.entityId = entityId
            self.errorMessage = errorMessage
            self.links = links
        }
    }
}

extension Bol.Retailer.ProcessStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "SUCCESS": .success
            case "FAILURE": .failure
            case "TIMEOUT": .timeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .success: "SUCCESS"
        case .failure: "FAILURE"
        case .timeout: "TIMEOUT"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.ProcessStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case success
        case failure
        case timeout
        case other(String)
    }
}
