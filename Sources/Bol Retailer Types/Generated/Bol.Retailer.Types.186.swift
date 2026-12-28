public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReturnProcessingResult: Hashable, Sendable, JSON.Coded {
        public var quantity: Int32
        @Named("processingResult")
        public var processingResult: String
        @Named("handlingResult")
        public var handlingResult: String
        @Named("processingDateTime")
        public var processingDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(quantity: Int32, processingResult: String, handlingResult: String, processingDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.quantity = quantity
            self.processingResult = processingResult
            self.handlingResult = handlingResult
            self.processingDateTime = processingDateTime
        }
    }
}
