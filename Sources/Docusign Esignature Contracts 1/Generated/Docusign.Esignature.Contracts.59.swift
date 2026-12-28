public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Views: Views.Interface, Sendable {
        public protocol Interface {
            var identityManualReview: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Views.IdentityManualReview { get }
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Views: HTTP.Interface {}
