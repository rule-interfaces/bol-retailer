public import Coder
import Coder_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_JSON
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplenishmentLine: Hashable, Sendable, JSON.Coded {
        @Named("lineState")
        public let lineState: Bol.Retailer.ReplenishmentLine.LineState
        @Named("quantityReceived")
        public var quantityReceived: Int32
        @Named("quantityInProgress")
        public var quantityInProgress: Int32
        @Named("quantityWithGradedState")
        public var quantityWithGradedState: Int32
        @Named("quantityWithRegularState")
        public var quantityWithRegularState: Int32
        public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>?
        @Named("quantityAnnounced")
        public var quantityAnnounced: Int32?

        public init(
            quantityReceived: Int32,
            quantityInProgress: Int32,
            quantityWithGradedState: Int32,
            quantityWithRegularState: Int32,
            ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>? = nil,
            quantityAnnounced: Int32? = nil
        ) {
            self.quantityReceived = quantityReceived
            self.quantityInProgress = quantityInProgress
            self.quantityWithGradedState = quantityWithGradedState
            self.quantityWithRegularState = quantityWithRegularState
            self.ean = ean
            self.quantityAnnounced = quantityAnnounced
            self.lineState = .announcedUnannouncedUnknown
        }

        private init(
            lineState: Bol.Retailer.ReplenishmentLine.LineState,
            quantityReceived: Int32,
            quantityInProgress: Int32,
            quantityWithGradedState: Int32,
            quantityWithRegularState: Int32,
            ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>?,
            quantityAnnounced: Int32?
        ) {
            self.lineState = lineState
            self.quantityReceived = quantityReceived
            self.quantityInProgress = quantityInProgress
            self.quantityWithGradedState = quantityWithGradedState
            self.quantityWithRegularState = quantityWithRegularState
            self.ean = ean
            self.quantityAnnounced = quantityAnnounced
        }
    }
}

extension Bol.Retailer.ReplenishmentLine.LineState {
    public var description: String { rawValue }
}

extension Bol.Retailer.ReplenishmentLine {
    public enum LineState: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case announcedUnannouncedUnknown = "ANNOUNCED, UNANNOUNCED, UNKNOWN"
    }
}
