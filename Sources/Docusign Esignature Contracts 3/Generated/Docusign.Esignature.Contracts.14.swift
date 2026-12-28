public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DocusignEsignatureContracts3.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Views: Views.Interface, Sendable {
        public protocol Interface {
            var console: DocusignEsignatureContracts3.Accounts.Views.Console { get }
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Views: HTTP.Interface {}
