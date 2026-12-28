public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryOption: Hashable, Sendable, JSON.Coded {
        @Named("shippingLabelOfferId")
        public var shippingLabelOfferId: String
        public var recommended: Bool
        @Named("transporterCode")
        public var transporterCode: String
        @Named("labelType")
        public var labelType: Bol.Retailer.DeliveryOption.LabelType
        @Named("labelDisplayName")
        public var labelDisplayName: String
        @Named("labelPrice")
        public var labelPrice: Bol.Retailer.LabelPrice
        @Named("packageRestrictions")
        public var packageRestrictions: Bol.Retailer.PackageRestrictions
        @Named("validUntilDate")
        public var validUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("handoverDetails")
        public var handoverDetails: Bol.Retailer.DeliveryOption.HandoverDetails?

        public init(
            shippingLabelOfferId: String,
            recommended: Bool,
            transporterCode: String,
            labelType: Bol.Retailer.DeliveryOption.LabelType,
            labelDisplayName: String,
            labelPrice: Bol.Retailer.LabelPrice,
            packageRestrictions: Bol.Retailer.PackageRestrictions,
            validUntilDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            handoverDetails: Bol.Retailer.DeliveryOption.HandoverDetails? = nil
        ) {
            self.shippingLabelOfferId = shippingLabelOfferId
            self.recommended = recommended
            self.transporterCode = transporterCode
            self.labelType = labelType
            self.labelDisplayName = labelDisplayName
            self.labelPrice = labelPrice
            self.packageRestrictions = packageRestrictions
            self.validUntilDate = validUntilDate
            self.handoverDetails = handoverDetails
        }
    }
}

extension Bol.Retailer.DeliveryOption.LabelType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PARCEL": .parcel
            case "MAILBOX": .mailbox
            case "MAILBOX_LIGHT": .mailboxLight
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .parcel: "PARCEL"
        case .mailbox: "MAILBOX"
        case .mailboxLight: "MAILBOX_LIGHT"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.DeliveryOption.HandoverDetails.CollectionMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DROP_OFF": .dropOff
            case "PICK_UP": .pickUp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dropOff: "DROP_OFF"
        case .pickUp: "PICK_UP"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.DeliveryOption.HandoverDetails {
    public enum CollectionMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dropOff
        case pickUp
        case other(String)
    }
}

extension Bol.Retailer.DeliveryOption {
    public enum LabelType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case parcel
        case mailbox
        case mailboxLight
        case other(String)
    }
}

extension Bol.Retailer.DeliveryOption {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HandoverDetails: Hashable, Sendable, JSON.Coded {
        @Named("meetsCustomerExpectation")
        public var meetsCustomerExpectation: Bool?
        @Named("earliestHandoverDateTime")
        public var earliestHandoverDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("latestHandoverDateTime")
        public var latestHandoverDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("collectionMethod")
        public var collectionMethod: Bol.Retailer.DeliveryOption.HandoverDetails.CollectionMethod?

        public init(
            meetsCustomerExpectation: Bool? = nil,
            earliestHandoverDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            latestHandoverDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            collectionMethod: Bol.Retailer.DeliveryOption.HandoverDetails.CollectionMethod? = nil
        ) {
            self.meetsCustomerExpectation = meetsCustomerExpectation
            self.earliestHandoverDateTime = earliestHandoverDateTime
            self.latestHandoverDateTime = latestHandoverDateTime
            self.collectionMethod = collectionMethod
        }
    }
}
