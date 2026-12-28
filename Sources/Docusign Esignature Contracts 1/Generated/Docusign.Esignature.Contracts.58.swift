public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Views {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IdentityManualReview: IdentityManualReview.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, envelopeId: String, recipientId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ViewUrl
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Views.IdentityManualReview: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Views.IdentityManualReview.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "recipients"
        \.recipientId
        "views/identity_manual_review"
    }
}
