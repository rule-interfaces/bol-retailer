import Bol_Retailer
import Byte
import JSON
import Testing

@Suite struct `Bol.Retailer.NotForSaleReasons Tests` {}

extension `Bol.Retailer.NotForSaleReasons Tests` {
    static func read(_ content: [Byte]) -> Bol.Retailer.NotForSaleReasons? {
        do throws(JSON.Error) {
            return try Bol.Retailer.NotForSaleReasons.coder.parse(content.span)
        } catch {
            return nil
        }
    }

    static func written(_ reasons: Bol.Retailer.NotForSaleReasons) -> [Byte] {
        do throws(JSON.Error) {
            return try Bol.Retailer.NotForSaleReasons.coder.serialize(reasons)
        } catch {
            return []
        }
    }

    @Test
    func `the example of bol's description is read and written back`() throws {
        let text = #"{"offerId":"123456789","countries":[{"countryCode":"NL","reasons":[{"category":"PRICE","code":"4000-1","description":"Price too high"}]}]}"#
        let reasons = try #require(Self.read(text.utf8.map(Byte.init(bitPattern:))))
        let written = Self.written(reasons)
        let again = Self.read(written)
        #expect(again == reasons)
        #expect(written.count == text.utf8.count)
    }
}
