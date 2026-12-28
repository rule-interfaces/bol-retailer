import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadReportAsset: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var labels: [String]
        public var status: Bol.Retailer.UploadReportAsset.Status
        @Named("subStatus")
        public var subStatus: Bol.Retailer.UploadReportAsset.SubStatus?
        @Named("subStatusDescription")
        public var subStatusDescription: String?

        public init(url: String, labels: [String], status: Bol.Retailer.UploadReportAsset.Status, subStatus: Bol.Retailer.UploadReportAsset.SubStatus? = nil, subStatusDescription: String? = nil) {
            self.url = url
            self.labels = labels
            self.status = status
            self.subStatus = subStatus
            self.subStatusDescription = subStatusDescription
        }
    }
}

extension Bol.Retailer.UploadReportAsset.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN_PROGRESS": .inProgress
            case "DECLINED": .declined
            case "PUBLISHED": .published
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "IN_PROGRESS"
        case .declined: "DECLINED"
        case .published: "PUBLISHED"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.UploadReportAsset.SubStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DELETED": .deleted
            case "DOWNLOAD_FAILED_404": .downloadFailed404
            case "DOWNLOAD_FAILED_UNAUTHORIZED": .downloadFailedUnauthorized
            case "IMAGE_FLAGGED_AS_DUPLICATE": .imageFlaggedAsDuplicate
            case "IMAGE_RATE_LIMITED": .imageRateLimited
            case "IMPORT_FAILED": .importFailed
            case "LABEL_UPDATED": .labelUpdated
            case "MATCH_TO_PRODUCT_FAILED": .matchToProductFailed
            case "NOT_VALID_FOR_IMPORT": .notValidForImport
            case "PUBLISHED": .published
            case "RECEIVED": .received
            case "SCORED_OTHER_IMAGE_WON": .scoredOtherImageWon
            case "STORED": .stored
            case "SUPPLIED_FLAGGED_AS_BLACKLISTED": .suppliedFlaggedAsBlacklisted
            case "UNKNOWN": .unknown
            case "UNPUBLISHED": .unpublished
            case "UNSUPPORTED_MIMETYPE": .unsupportedMimetype
            case "UPLOAD_CANCELLED": .uploadCancelled
            case "UPLOAD_DEADLINE_REACHED": .uploadDeadlineReached
            case "UPLOAD_FAILED": .uploadFailed
            case "UPLOAD_REJECTED": .uploadRejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deleted: "DELETED"
        case .downloadFailed404: "DOWNLOAD_FAILED_404"
        case .downloadFailedUnauthorized: "DOWNLOAD_FAILED_UNAUTHORIZED"
        case .imageFlaggedAsDuplicate: "IMAGE_FLAGGED_AS_DUPLICATE"
        case .imageRateLimited: "IMAGE_RATE_LIMITED"
        case .importFailed: "IMPORT_FAILED"
        case .labelUpdated: "LABEL_UPDATED"
        case .matchToProductFailed: "MATCH_TO_PRODUCT_FAILED"
        case .notValidForImport: "NOT_VALID_FOR_IMPORT"
        case .published: "PUBLISHED"
        case .received: "RECEIVED"
        case .scoredOtherImageWon: "SCORED_OTHER_IMAGE_WON"
        case .stored: "STORED"
        case .suppliedFlaggedAsBlacklisted: "SUPPLIED_FLAGGED_AS_BLACKLISTED"
        case .unknown: "UNKNOWN"
        case .unpublished: "UNPUBLISHED"
        case .unsupportedMimetype: "UNSUPPORTED_MIMETYPE"
        case .uploadCancelled: "UPLOAD_CANCELLED"
        case .uploadDeadlineReached: "UPLOAD_DEADLINE_REACHED"
        case .uploadFailed: "UPLOAD_FAILED"
        case .uploadRejected: "UPLOAD_REJECTED"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.UploadReportAsset {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case declined
        case published
        case other(String)
    }
}

extension Bol.Retailer.UploadReportAsset {
    public enum SubStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deleted
        case downloadFailed404
        case downloadFailedUnauthorized
        case imageFlaggedAsDuplicate
        case imageRateLimited
        case importFailed
        case labelUpdated
        case matchToProductFailed
        case notValidForImport
        case published
        case received
        case scoredOtherImageWon
        case stored
        case suppliedFlaggedAsBlacklisted
        case unknown
        case unpublished
        case unsupportedMimetype
        case uploadCancelled
        case uploadDeadlineReached
        case uploadFailed
        case uploadRejected
        case other(String)
    }
}
