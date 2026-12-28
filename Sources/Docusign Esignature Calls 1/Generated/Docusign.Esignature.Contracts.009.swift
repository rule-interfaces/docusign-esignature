public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DocusignEsignatureContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CurrentUser: CurrentUser.Interface, Sendable {
        public protocol Interface {
            var notary: DocusignEsignatureContracts.API.CurrentUser.Notary { get }
            var passwordRules: DocusignEsignatureContracts.API.CurrentUser.PasswordRules { get }
        }
    }
}

extension DocusignEsignatureContracts.API.CurrentUser: HTTP.Interface {}
