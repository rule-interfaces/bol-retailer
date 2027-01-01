import Bol_Retailer
import HTTP
import HTTP_Router
import IETF_RFC_9110
import Testing

@Suite struct `Bol.Retailer.Failure Tests` {
    @Test
    func `a refusal is read as it is written`() throws {
        let failure = Bol.Retailer.Failure.refused(
            .badRequest,
            title: "Bad Request",
            detail: "The request is not valid.",
            violations: [.init(name: "ean", reason: "is not an EAN")]
        )
        var response = HTTP.Router.Response(status: .ok)
        try Bol.Retailer.Failure.refusal.serialize(failure, into: &response)

        #expect(response.status == .badRequest)
        #expect(try Bol.Retailer.Failure.refusal.parse(&response) == failure)
    }

    @Test
    func `a request that reached no server is unreachable`() {
        #expect(Bol.Retailer.Failure.unreachable(CancellationError()) == .unreachable)
    }
}
