public import Bol_Retailer

extension Bol.Retailer.API {
    public enum Laws {}
}

extension Bol.Retailer.API.Laws {
    public static func reads(_ call: Bol.Retailer.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Bol.Retailer.API.router)
    }
}
