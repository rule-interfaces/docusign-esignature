public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DocusignEsignatureContracts1.Accounts.Envelopes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Comments: Comments.Interface, Sendable {
        public protocol Interface {
            var transcript: DocusignEsignatureContracts1.Accounts.Envelopes.Comments.Transcript { get }
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Comments: HTTP.Interface {}
