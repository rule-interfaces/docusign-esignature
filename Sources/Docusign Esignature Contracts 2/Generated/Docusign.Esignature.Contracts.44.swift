public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DocusignEsignatureContracts2.Accounts.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Views: Views.Interface, Sendable {
        public protocol Interface {
            var edit: DocusignEsignatureContracts2.Accounts.Templates.Views.Edit { get }
            var recipientPreview: DocusignEsignatureContracts2.Accounts.Templates.Views.RecipientPreview { get }
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Views: HTTP.Interface {}
