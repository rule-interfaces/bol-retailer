public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolicyViolation: Hashable, Sendable, JSON.Coded {
        @Named("violationId")
        public var violationId: String
        @Named("registrationDateTime")
        public var registrationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var category: String
        @Named("subCategory")
        public var subCategory: String
        @Named("violationType")
        public var violationType: Bol.Retailer.PolicyViolation.ViolationType
        public var points: Int32
        @Named("isProportionalityApplied")
        public var isProportionalityApplied: Bool
        @Named("preProportionalPoints")
        public var preProportionalPoints: Int32?

        public init(
            violationId: String,
            registrationDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            category: String,
            subCategory: String,
            violationType: Bol.Retailer.PolicyViolation.ViolationType,
            points: Int32,
            isProportionalityApplied: Bool,
            preProportionalPoints: Int32? = nil
        ) {
            self.violationId = violationId
            self.registrationDateTime = registrationDateTime
            self.category = category
            self.subCategory = subCategory
            self.violationType = violationType
            self.points = points
            self.isProportionalityApplied = isProportionalityApplied
            self.preProportionalPoints = preProportionalPoints
        }
    }
}

extension Bol.Retailer.PolicyViolation.ViolationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POINTS_ADDITION": .pointsAddition
            case "POINTS_DEDUCTION": .pointsDeduction
            case "WARNING": .warning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pointsAddition: "POINTS_ADDITION"
        case .pointsDeduction: "POINTS_DEDUCTION"
        case .warning: "WARNING"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.PolicyViolation {
    public enum ViolationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pointsAddition
        case pointsDeduction
        case warning
        case other(String)
    }
}
