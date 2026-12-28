public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DocusignEsignatureContracts1.Accounts.Envelopes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Views: Views.Interface, Sendable {
        public protocol Interface {
            var correct: DocusignEsignatureContracts1.Accounts.Envelopes.Views.Correct { get }
            var edit: DocusignEsignatureContracts1.Accounts.Envelopes.Views.Edit { get }
            var recipient: DocusignEsignatureContracts1.Accounts.Envelopes.Views.Recipient { get }
            var recipientPreview: DocusignEsignatureContracts1.Accounts.Envelopes.Views.RecipientPreview { get }
            var sender: DocusignEsignatureContracts1.Accounts.Envelopes.Views.Sender { get }
            var shared: DocusignEsignatureContracts1.Accounts.Envelopes.Views.Shared { get }
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Views: HTTP.Interface {}
