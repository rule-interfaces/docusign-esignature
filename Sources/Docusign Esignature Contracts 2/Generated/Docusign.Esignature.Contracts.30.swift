public import Docusign_Esignature_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts2.Accounts.Templates.Documents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HtmlDefinitions: HtmlDefinitions.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, templateId: String, documentId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentHtmlDefinitionOriginals
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.HtmlDefinitions: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.HtmlDefinitions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "documents"
        \.documentId
        "html_definitions"
    }
}
