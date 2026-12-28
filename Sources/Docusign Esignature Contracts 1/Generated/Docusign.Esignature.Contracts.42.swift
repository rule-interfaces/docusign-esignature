public import Docusign_Esignature_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tabs: Tabs.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, envelopeId: String, documentId: String, pageNumber: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeDocumentTabs
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages.Tabs: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages.Tabs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "documents"
        \.documentId
        "pages"
        \.pageNumber
        "tabs"
    }
}
