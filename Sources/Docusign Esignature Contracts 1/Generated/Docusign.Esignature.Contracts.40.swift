public import Docusign_Esignature_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HtmlDefinitions: HtmlDefinitions.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, envelopeId: String, documentId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentHtmlDefinitionOriginals
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.HtmlDefinitions: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.HtmlDefinitions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "documents"
        \.documentId
        "html_definitions"
    }
}
