public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DocusignEsignatureContracts1.Accounts.Connect {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct All: All.Interface, Sendable {
        public protocol Interface {
            var users: DocusignEsignatureContracts1.Accounts.Connect.All.Users { get }
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.All: HTTP.Interface {}
