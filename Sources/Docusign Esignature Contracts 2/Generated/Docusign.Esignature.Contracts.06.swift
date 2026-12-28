public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_3
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts2.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IdentityVerification: IdentityVerification.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: DocusignEsignatureContracts2.Accounts.IdentityVerification.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountIdentityVerificationResponse
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.IdentityVerification: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.IdentityVerification.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "identity_verification"
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.IdentityVerification.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.IdentityVerification {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.IdentityVerification.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var identityVerificationWorkflowStatus: String?

        public init(identityVerificationWorkflowStatus: String? = nil) {
            self.identityVerificationWorkflowStatus = identityVerificationWorkflowStatus
        }
    }
}
