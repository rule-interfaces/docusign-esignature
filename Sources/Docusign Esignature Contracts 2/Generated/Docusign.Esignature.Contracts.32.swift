public import Docusign_Esignature_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tabs: Tabs.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, templateId: String, documentId: String, pageNumber: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TemplateDocumentTabs
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.Tabs: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.Tabs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "documents"
        \.documentId
        "pages"
        \.pageNumber
        "tabs"
    }
}
