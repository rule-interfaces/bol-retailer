import Bol_Retailer
import JSON
import Testing

@Suite struct `Bol.Retailer.NotForSaleReasons Tests` {}

extension `Bol.Retailer.NotForSaleReasons Tests` {
    @Test
    func `the example of bol's description is read and written back`() throws {
        let text = #"{"offerId":"123456789","countries":[{"countryCode":"NL","reasons":[{"category":"PRICE","code":"4000-1","description":"Price too high"}]}]}"#
        let reasons = try Bol.Retailer.NotForSaleReasons.coder.parse(Array(text.utf8).span)
        var written: [UInt8] = []
        try Bol.Retailer.NotForSaleReasons.coder.serialize(reasons, into: &written)
        #expect(try Bol.Retailer.NotForSaleReasons.coder.parse(written.span) == reasons)
        #expect(written.count == text.utf8.count)
    }
}
