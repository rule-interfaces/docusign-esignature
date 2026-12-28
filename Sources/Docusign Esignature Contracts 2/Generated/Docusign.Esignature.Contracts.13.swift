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

extension DocusignEsignatureContracts2.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SearchFolders: SearchFolders.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                searchFolderId: String,
                _ query: DocusignEsignatureContracts2.Accounts.SearchFolders.Request.GetQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.FolderItemResponse
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.SearchFolders: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.SearchFolders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "search_folders"
        \.searchFolderId
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.SearchFolders.Request.GetQuery.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.SearchFolders {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.SearchFolders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var all: String?
        public var count: String?
        public var fromDate: String?
        public var includeRecipients: String?
        public var order: String?
        public var orderBy: String?
        public var startPosition: String?
        public var toDate: String?

        public init(
            all: String? = nil,
            count: String? = nil,
            fromDate: String? = nil,
            includeRecipients: String? = nil,
            order: String? = nil,
            orderBy: String? = nil,
            startPosition: String? = nil,
            toDate: String? = nil
        ) {
            self.all = all
            self.count = count
            self.fromDate = fromDate
            self.includeRecipients = includeRecipients
            self.order = order
            self.orderBy = orderBy
            self.startPosition = startPosition
            self.toDate = toDate
        }
    }
}
