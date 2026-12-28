public import Coder
import Coder_Macros
public import GS1_General_Specifications_Standard
import GS1_General_Specifications_Standard_JSON
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReducedShipmentItem: Hashable, Sendable, JSON.Coded {
        @Named("orderItemId")
        public var orderItemId: String
        public var ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>

        public init(orderItemId: String, ean: Coder::Coder.Text<GS1.GeneralSpecificationsStandard.GTIN>) {
            self.orderItemId = orderItemId
            self.ean = ean
        }
    }
}
