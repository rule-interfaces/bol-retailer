public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryInformation: Hashable, Sendable, JSON.Coded {
        @Named("expectedDeliveryDate")
        public var expectedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("destinationWarehouse")
        public var destinationWarehouse: Bol.Retailer.DestinationWarehouse
        @Named("transporterCode")
        public var transporterCode: String?

        public init(expectedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, destinationWarehouse: Bol.Retailer.DestinationWarehouse, transporterCode: String? = nil) {
            self.expectedDeliveryDate = expectedDeliveryDate
            self.destinationWarehouse = destinationWarehouse
            self.transporterCode = transporterCode
        }
    }
}
