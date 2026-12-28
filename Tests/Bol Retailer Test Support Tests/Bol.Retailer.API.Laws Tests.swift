import Bol_Retailer
import Bol_Retailer_Test_Support
import Byte
import Testing

@Suite struct `Bol.Retailer.API.Laws Tests` {}

extension `Bol.Retailer.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Bol.Retailer.API.Call = .retailer(.inventory(.get(.init())))
        let api = Bol.Retailer.API(sending: { request in
            guard request.target.reference == "/retailer/inventory" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"inventory":[]}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Bol.Retailer.API.Laws.reads(call))
        #expect(try await Bol.Retailer.Path(api).retailer.inventory.get().inventory.isEmpty)
    }
}
