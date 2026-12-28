public import Docusign_Esignature_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts.API.CurrentUser.Notary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Journals: Journals.Interface, Sendable {
        public protocol Interface {
            func list(_ query: DocusignEsignatureContracts.API.CurrentUser.Notary.Journals.Request.ListQuery) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.NotaryJournalList
        }
    }
}

extension DocusignEsignatureContracts.API.CurrentUser.Notary.Journals: HTTP.Interface {}

extension DocusignEsignatureContracts.API.CurrentUser.Notary.Journals.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/current_user/notary/journals"
        HTTP.Query.form(DocusignEsignatureContracts.API.CurrentUser.Notary.Journals.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts.API.CurrentUser.Notary.Journals {
    public enum Request {}
}

extension DocusignEsignatureContracts.API.CurrentUser.Notary.Journals.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var count: String?
        public var searchText: String?
        public var startPosition: String?

        public init(count: String? = nil, searchText: String? = nil, startPosition: String? = nil) {
            self.count = count
            self.searchText = searchText
            self.startPosition = startPosition
        }
    }
}
