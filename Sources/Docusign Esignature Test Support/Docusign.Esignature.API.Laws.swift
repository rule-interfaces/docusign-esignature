public import Docusign_Esignature

extension Docusign.Esignature.API {
    public enum Laws {}
}

extension Docusign.Esignature.API.Laws {
    public static func reads(_ call: Docusign.Esignature.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Docusign.Esignature.API.router)
    }
}
