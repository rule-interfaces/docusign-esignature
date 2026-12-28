public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts2.Accounts.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AutoMatch: AutoMatch.Interface, Sendable {
        public protocol Interface {
            func update(
                accountId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.AutoMatch.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TemplateAutoMatchList
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.AutoMatch: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Templates.AutoMatch.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "templates/auto_match"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.AutoMatch.Request.Update.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.AutoMatch {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Templates.AutoMatch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var templates: [Docusign.Esignature.TemplateAutoMatch]?

        public init(templates: [Docusign.Esignature.TemplateAutoMatch]? = nil) {
            self.templates = templates
        }
    }
}
