import Bol_Retailer
import Bol_Retailer_Test_Support
import Testing

@Suite struct `Bol.Retailer.API.Laws Tests` {}

extension `Bol.Retailer.API.Laws Tests` {
    @Test
    func `a call is read back from the request that was written for it`() throws {
        #expect(try Bol.Retailer.API.Laws.reads(.retailer(.inventory(.get(.init())))))
    }
}
