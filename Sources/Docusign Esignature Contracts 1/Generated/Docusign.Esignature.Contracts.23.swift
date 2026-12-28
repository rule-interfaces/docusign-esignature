public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DocusignEsignatureContracts1.Accounts.Connect.Envelopes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Publish: Publish.Interface, Sendable {
        public protocol Interface {
            var historical: DocusignEsignatureContracts1.Accounts.Connect.Envelopes.Publish.Historical { get }
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Envelopes.Publish: HTTP.Interface {}
