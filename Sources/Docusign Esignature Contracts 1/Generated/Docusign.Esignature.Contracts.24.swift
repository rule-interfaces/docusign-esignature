public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DocusignEsignatureContracts1.Accounts.Connect {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Envelopes: Envelopes.Interface, Sendable {
        public protocol Interface {
            var retryQueue: DocusignEsignatureContracts1.Accounts.Connect.Envelopes.RetryQueue { get }
            var publish: DocusignEsignatureContracts1.Accounts.Connect.Envelopes.Publish { get }
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Envelopes: HTTP.Interface {}
