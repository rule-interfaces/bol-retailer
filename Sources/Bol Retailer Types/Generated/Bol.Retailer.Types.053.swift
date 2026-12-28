import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetailerInformationResponse: Hashable, Sendable, JSON.Coded {
        @Named("retailerId")
        public var retailerId: String
        @Named("displayName")
        public var displayName: String
        @Named("companyName")
        public var companyName: String
        @Named("vatNumber")
        public var vatNumber: String
        @Named("registrationDate")
        public var registrationDate: String
        @Named("kvkNumber")
        public var kvkNumber: String?
        @Named("topRetailer")
        public var topRetailer: Bool?
        @Named("ratingMethod")
        public var ratingMethod: Bol.Retailer.RetailerInformationResponse.RatingMethod?
        @Named("retailerRating")
        public var retailerRating: Bol.Retailer.RetailerInformationResponse.RetailerRating?
        @Named("retailerReview")
        public var retailerReview: Bol.Retailer.RetailerInformationResponse.RetailerReview?

        public init(
            retailerId: String,
            displayName: String,
            companyName: String,
            vatNumber: String,
            registrationDate: String,
            kvkNumber: String? = nil,
            topRetailer: Bool? = nil,
            ratingMethod: Bol.Retailer.RetailerInformationResponse.RatingMethod? = nil,
            retailerRating: Bol.Retailer.RetailerInformationResponse.RetailerRating? = nil,
            retailerReview: Bol.Retailer.RetailerInformationResponse.RetailerReview? = nil
        ) {
            self.retailerId = retailerId
            self.displayName = displayName
            self.companyName = companyName
            self.vatNumber = vatNumber
            self.registrationDate = registrationDate
            self.kvkNumber = kvkNumber
            self.topRetailer = topRetailer
            self.ratingMethod = ratingMethod
            self.retailerRating = retailerRating
            self.retailerReview = retailerReview
        }
    }
}

extension Bol.Retailer.RetailerInformationResponse.RatingMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_REVIEWS": .allReviews
            case "THREE_MONTHS": .threeMonths
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allReviews: "ALL_REVIEWS"
        case .threeMonths: "THREE_MONTHS"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.RetailerInformationResponse {
    public enum RatingMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allReviews
        case threeMonths
        case other(String)
    }
}

extension Bol.Retailer.RetailerInformationResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetailerRating: Hashable, Sendable, JSON.Coded {
        @Named("retailerRating")
        public var retailerRating: Double
        @Named("productInformationRating")
        public var productInformationRating: Double?
        @Named("deliveryTimeRating")
        public var deliveryTimeRating: Double?
        @Named("shippingRating")
        public var shippingRating: Double?
        @Named("serviceRating")
        public var serviceRating: Double?

        public init(retailerRating: Double, productInformationRating: Double? = nil, deliveryTimeRating: Double? = nil, shippingRating: Double? = nil, serviceRating: Double? = nil) {
            self.retailerRating = retailerRating
            self.productInformationRating = productInformationRating
            self.deliveryTimeRating = deliveryTimeRating
            self.shippingRating = shippingRating
            self.serviceRating = serviceRating
        }
    }
}

extension Bol.Retailer.RetailerInformationResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetailerReview: Hashable, Sendable, JSON.Coded {
        @Named("totalReviewCount")
        public var totalReviewCount: Int32
        @Named("positiveReviewCount")
        public var positiveReviewCount: Int32
        @Named("neutralReviewCount")
        public var neutralReviewCount: Int32
        @Named("negativeReviewCount")
        public var negativeReviewCount: Int32
        @Named("approvalPercentage")
        public var approvalPercentage: Int32?

        public init(totalReviewCount: Int32, positiveReviewCount: Int32, neutralReviewCount: Int32, negativeReviewCount: Int32, approvalPercentage: Int32? = nil) {
            self.totalReviewCount = totalReviewCount
            self.positiveReviewCount = positiveReviewCount
            self.neutralReviewCount = neutralReviewCount
            self.negativeReviewCount = negativeReviewCount
            self.approvalPercentage = approvalPercentage
        }
    }
}
