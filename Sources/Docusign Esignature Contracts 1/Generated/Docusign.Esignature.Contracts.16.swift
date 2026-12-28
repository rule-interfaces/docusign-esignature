import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts1.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CaptiveRecipients: CaptiveRecipients.Interface, Sendable {
        public protocol Interface {
            func delete(
                accountId: String,
                recipientPart: String,
                _ request: DocusignEsignatureContracts1.Accounts.CaptiveRecipients.Request.Delete
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CaptiveRecipientInformation
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.CaptiveRecipients: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.CaptiveRecipients.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "captive_recipients"
        \.recipientPart
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.CaptiveRecipients.Request.Delete.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.CaptiveRecipients {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.CaptiveRecipients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("captiveRecipients")
        public var captiveRecipients: [Docusign.Esignature.CaptiveRecipient]?

        public init(captiveRecipients: [Docusign.Esignature.CaptiveRecipient]? = nil) {
            self.captiveRecipients = captiveRecipients
        }
    }
}
