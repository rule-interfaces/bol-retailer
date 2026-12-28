public import Coder
import Coder_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_JSON
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReducedReturnItem: Hashable, Sendable, JSON.Coded {
        @Named("rmaId")
        public var rmaId: String
        @Named("orderId")
        public var orderId: String
        public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>
        @Named("expectedQuantity")
        public var expectedQuantity: Int32
        @Named("returnReason")
        public var returnReason: Bol.Retailer.ReturnReason
        public var handled: Bool
        @Named("processingResults")
        public var processingResults: [Bol.Retailer.ReturnProcessingResult]

        public init(
            rmaId: String,
            orderId: String,
            ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>,
            expectedQuantity: Int32,
            returnReason: Bol.Retailer.ReturnReason,
            handled: Bool,
            processingResults: [Bol.Retailer.ReturnProcessingResult]
        ) {
            self.rmaId = rmaId
            self.orderId = orderId
            self.ean = ean
            self.expectedQuantity = expectedQuantity
            self.returnReason = returnReason
            self.handled = handled
            self.processingResults = processingResults
        }
    }
}
