import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadReportResponse: Hashable, Sendable, JSON.Coded {
        @Named("uploadId")
        public var uploadId: String
        public var language: Bol.Retailer.UploadReportResponse.Language
        public var status: Bol.Retailer.UploadReportResponse.Status
        public var attributes: [Bol.Retailer.UploadReportAttribute]
        public var assets: [Bol.Retailer.UploadReportAsset]?

        public init(
            uploadId: String,
            language: Bol.Retailer.UploadReportResponse.Language,
            status: Bol.Retailer.UploadReportResponse.Status,
            attributes: [Bol.Retailer.UploadReportAttribute],
            assets: [Bol.Retailer.UploadReportAsset]? = nil
        ) {
            self.uploadId = uploadId
            self.language = language
            self.status = status
            self.attributes = attributes
            self.assets = assets
        }
    }
}

extension Bol.Retailer.UploadReportResponse.Language {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "nl": .nl
            case "nl-BE": .nlBe
            case "fr": .fr
            case "fr-BE": .frBe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nl: "nl"
        case .nlBe: "nl-BE"
        case .fr: "fr"
        case .frBe: "fr-BE"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.UploadReportResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN_PROGRESS": .inProgress
            case "COMPLETED": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "IN_PROGRESS"
        case .completed: "COMPLETED"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.UploadReportResponse {
    public enum Language: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nl
        case nlBe
        case fr
        case frBe
        case other(String)
    }
}

extension Bol.Retailer.UploadReportResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case other(String)
    }
}
