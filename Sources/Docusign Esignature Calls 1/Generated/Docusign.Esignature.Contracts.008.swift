public import Docusign_Esignature_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts.API.CurrentUser {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PasswordRules: PasswordRules.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserPasswordRules
        }
    }
}

extension DocusignEsignatureContracts.API.CurrentUser.PasswordRules: HTTP.Interface {}

extension DocusignEsignatureContracts.API.CurrentUser.PasswordRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/current_user/password_rules"
    }
}
