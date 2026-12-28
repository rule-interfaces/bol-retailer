import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadReportAttribute: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var values: [Bol.Retailer.UploadReportValue]
        public var status: Bol.Retailer.UploadReportAttribute.Status
        @Named("subStatus")
        public var subStatus: Bol.Retailer.UploadReportAttribute.SubStatus?
        @Named("subStatusDescription")
        public var subStatusDescription: String?

        public init(
            id: String,
            values: [Bol.Retailer.UploadReportValue],
            status: Bol.Retailer.UploadReportAttribute.Status,
            subStatus: Bol.Retailer.UploadReportAttribute.SubStatus? = nil,
            subStatusDescription: String? = nil
        ) {
            self.id = id
            self.values = values
            self.status = status
            self.subStatus = subStatus
            self.subStatusDescription = subStatusDescription
        }
    }
}

extension Bol.Retailer.UploadReportAttribute.Status {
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

extension Bol.Retailer.UploadReportAttribute.SubStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKED_BY_RATE_LIMITER": .blockedByRateLimiter
            case "CREATED": .created
            case "DEPRECATED": .deprecated
            case "IDENTICAL_VALUE_AS_BEFORE": .identicalValueAsBefore
            case "MATCH_TO_PRODUCT_FAILED": .matchToProductFailed
            case "NOT_CHANGED": .notChanged
            case "NOT_RECENT": .notRecent
            case "PROCESSING_STARTED": .processingStarted
            case "RECEIVED": .received
            case "REJECTED": .rejected
            case "REJECTED_BY_BRAND_AUTHORITY": .rejectedByBrandAuthority
            case "REJECTED_BY_LOGISTIC": .rejectedByLogistic
            case "REJECTED_NO_DATA": .rejectedNoData
            case "REJECTED_UNPROCESSABLE": .rejectedUnprocessable
            case "SELECTED": .selected
            case "SELECTED_BY_BRAND_AUTHORITY": .selectedByBrandAuthority
            case "SELECTED_BY_LOGISTIC": .selectedByLogistic
            case "SELECTION_DELETED": .selectionDeleted
            case "SELECTION_MERGED": .selectionMerged
            case "TIMED_OUT": .timedOut
            case "UPDATED": .updated
            case "UPLOADED": .uploaded
            case "UNKNOWN": .unknown
            case "VALID_EAN": .validEan
            case "VALIDATED": .validated
            case "VALIDATION_FAILED": .validationFailed
            case "VALIDATION_FAILED_DISABLED_GPC_CODE": .validationFailedDisabledGpcCode
            case "VALIDATION_FAILED_DOES_NOT_EXIST": .validationFailedDoesNotExist
            case "VALIDATION_FAILED_INVALID_DATE": .validationFailedInvalidDate
            case "VALIDATION_FAILED_INVALID_EAN": .validationFailedInvalidEan
            case "VALIDATION_FAILED_INVALID_FRACTION": .validationFailedInvalidFraction
            case "VALIDATION_FAILED_INVALID_GPC_CODE": .validationFailedInvalidGpcCode
            case "VALIDATION_FAILED_INVALID_INTEGER": .validationFailedInvalidInteger
            case "VALIDATION_FAILED_INVALID_ISODATE": .validationFailedInvalidIsodate
            case "VALIDATION_FAILED_INVALID_ISODATETIME": .validationFailedInvalidIsodatetime
            case "VALIDATION_FAILED_INVALID_LOV_VALUE": .validationFailedInvalidLovValue
            case "VALIDATION_FAILED_INVALID_MULTIPLE_VALUES": .validationFailedInvalidMultipleValues
            case "VALIDATION_FAILED_INVALID_NO_VALUES": .validationFailedInvalidNoValues
            case "VALIDATION_FAILED_INVALID_NUMBER": .validationFailedInvalidNumber
            case "VALIDATION_FAILED_INVALID_NUMERIC_TEXT": .validationFailedInvalidNumericText
            case "VALIDATION_FAILED_INVALID_TEXT": .validationFailedInvalidText
            case "VALIDATION_FAILED_INVALID_UNIT": .validationFailedInvalidUnit
            case "VALIDATION_FAILED_INVALID_URL": .validationFailedInvalidUrl
            case "VALIDATION_FAILED_INVALID_VALUES": .validationFailedInvalidValues
            case "VALIDATION_FAILED_NOT_ALLOWED": .validationFailedNotAllowed
            case "VALIDATION_FAILED_UNKNOWN_BASETYPE": .validationFailedUnknownBasetype
            case "WAITING_FOR_GLOBAL_ID": .waitingForGlobalId
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blockedByRateLimiter: "BLOCKED_BY_RATE_LIMITER"
        case .created: "CREATED"
        case .deprecated: "DEPRECATED"
        case .identicalValueAsBefore: "IDENTICAL_VALUE_AS_BEFORE"
        case .matchToProductFailed: "MATCH_TO_PRODUCT_FAILED"
        case .notChanged: "NOT_CHANGED"
        case .notRecent: "NOT_RECENT"
        case .processingStarted: "PROCESSING_STARTED"
        case .received: "RECEIVED"
        case .rejected: "REJECTED"
        case .rejectedByBrandAuthority: "REJECTED_BY_BRAND_AUTHORITY"
        case .rejectedByLogistic: "REJECTED_BY_LOGISTIC"
        case .rejectedNoData: "REJECTED_NO_DATA"
        case .rejectedUnprocessable: "REJECTED_UNPROCESSABLE"
        case .selected: "SELECTED"
        case .selectedByBrandAuthority: "SELECTED_BY_BRAND_AUTHORITY"
        case .selectedByLogistic: "SELECTED_BY_LOGISTIC"
        case .selectionDeleted: "SELECTION_DELETED"
        case .selectionMerged: "SELECTION_MERGED"
        case .timedOut: "TIMED_OUT"
        case .updated: "UPDATED"
        case .uploaded: "UPLOADED"
        case .unknown: "UNKNOWN"
        case .validEan: "VALID_EAN"
        case .validated: "VALIDATED"
        case .validationFailed: "VALIDATION_FAILED"
        case .validationFailedDisabledGpcCode: "VALIDATION_FAILED_DISABLED_GPC_CODE"
        case .validationFailedDoesNotExist: "VALIDATION_FAILED_DOES_NOT_EXIST"
        case .validationFailedInvalidDate: "VALIDATION_FAILED_INVALID_DATE"
        case .validationFailedInvalidEan: "VALIDATION_FAILED_INVALID_EAN"
        case .validationFailedInvalidFraction: "VALIDATION_FAILED_INVALID_FRACTION"
        case .validationFailedInvalidGpcCode: "VALIDATION_FAILED_INVALID_GPC_CODE"
        case .validationFailedInvalidInteger: "VALIDATION_FAILED_INVALID_INTEGER"
        case .validationFailedInvalidIsodate: "VALIDATION_FAILED_INVALID_ISODATE"
        case .validationFailedInvalidIsodatetime: "VALIDATION_FAILED_INVALID_ISODATETIME"
        case .validationFailedInvalidLovValue: "VALIDATION_FAILED_INVALID_LOV_VALUE"
        case .validationFailedInvalidMultipleValues: "VALIDATION_FAILED_INVALID_MULTIPLE_VALUES"
        case .validationFailedInvalidNoValues: "VALIDATION_FAILED_INVALID_NO_VALUES"
        case .validationFailedInvalidNumber: "VALIDATION_FAILED_INVALID_NUMBER"
        case .validationFailedInvalidNumericText: "VALIDATION_FAILED_INVALID_NUMERIC_TEXT"
        case .validationFailedInvalidText: "VALIDATION_FAILED_INVALID_TEXT"
        case .validationFailedInvalidUnit: "VALIDATION_FAILED_INVALID_UNIT"
        case .validationFailedInvalidUrl: "VALIDATION_FAILED_INVALID_URL"
        case .validationFailedInvalidValues: "VALIDATION_FAILED_INVALID_VALUES"
        case .validationFailedNotAllowed: "VALIDATION_FAILED_NOT_ALLOWED"
        case .validationFailedUnknownBasetype: "VALIDATION_FAILED_UNKNOWN_BASETYPE"
        case .waitingForGlobalId: "WAITING_FOR_GLOBAL_ID"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.UploadReportAttribute {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case declined
        case published
        case other(String)
    }
}

extension Bol.Retailer.UploadReportAttribute {
    public enum SubStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blockedByRateLimiter
        case created
        case deprecated
        case identicalValueAsBefore
        case matchToProductFailed
        case notChanged
        case notRecent
        case processingStarted
        case received
        case rejected
        case rejectedByBrandAuthority
        case rejectedByLogistic
        case rejectedNoData
        case rejectedUnprocessable
        case selected
        case selectedByBrandAuthority
        case selectedByLogistic
        case selectionDeleted
        case selectionMerged
        case timedOut
        case updated
        case uploaded
        case unknown
        case validEan
        case validated
        case validationFailed
        case validationFailedDisabledGpcCode
        case validationFailedDoesNotExist
        case validationFailedInvalidDate
        case validationFailedInvalidEan
        case validationFailedInvalidFraction
        case validationFailedInvalidGpcCode
        case validationFailedInvalidInteger
        case validationFailedInvalidIsodate
        case validationFailedInvalidIsodatetime
        case validationFailedInvalidLovValue
        case validationFailedInvalidMultipleValues
        case validationFailedInvalidNoValues
        case validationFailedInvalidNumber
        case validationFailedInvalidNumericText
        case validationFailedInvalidText
        case validationFailedInvalidUnit
        case validationFailedInvalidUrl
        case validationFailedInvalidValues
        case validationFailedNotAllowed
        case validationFailedUnknownBasetype
        case waitingForGlobalId
        case other(String)
    }
}
