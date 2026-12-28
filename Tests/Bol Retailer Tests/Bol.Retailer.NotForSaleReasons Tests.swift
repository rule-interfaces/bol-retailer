import Bol_Retailer
import Byte
import JSON
import Testing

@Suite struct `Bol.Retailer.NotForSaleReasons Tests` {}

extension `Bol.Retailer.NotForSaleReasons Tests` {
    static func read(_ bytes: [UInt8]) -> Bol.Retailer.NotForSaleReasons? {
        do throws(JSON.Error) {
            let content = bytes.map(Byte.init(bitPattern:))
            return try Bol.Retailer.NotForSaleReasons.coder.parse(content.span)
        } catch {
            return nil
        }
    }

    static func written(_ reasons: Bol.Retailer.NotForSaleReasons) -> [UInt8] {
        var written: [UInt8] = []
        do throws(JSON.Error) {
            try Bol.Retailer.NotForSaleReasons.coder.serialize(reasons, into: &written)
        } catch {
            return []
        }
        return written
    }

    @Test
    func `the example of bol's description is read and written back`() throws {
        let text = #"{"offerId":"123456789","countries":[{"countryCode":"NL","reasons":[{"category":"PRICE","code":"4000-1","description":"Price too high"}]}]}"#
        let reasons = try #require(Self.read(Array(text.utf8)))
        let written = Self.written(reasons)
        let again = Self.read(written)
        #expect(again == reasons)
        #expect(written.count == text.utf8.count)
    }
}
