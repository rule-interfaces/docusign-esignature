import Coder_Macros
public import Docusign_Esignature_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts2.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Folders: Folders.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: DocusignEsignatureContracts2.Accounts.Folders.Request.ListQuery) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.FoldersResponse
            func get(
                accountId: String,
                folderId: String,
                _ query: DocusignEsignatureContracts2.Accounts.Folders.Request.GetQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.FolderItemsResponse
            func update(
                accountId: String,
                folderId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Folders.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.FoldersResponse
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Folders: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Folders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "folders"
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.Folders.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Folders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "folders"
        \.folderId
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.Folders.Request.GetQuery.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Folders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "folders"
        \.folderId
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Folders.Request.Update.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Folders {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Folders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var count: String?
        public var include: String?
        public var includeItems: String?
        public var startPosition: String?
        public var subFolderDepth: String?
        public var template: String?
        public var userFilter: String?

        public init(
            count: String? = nil,
            include: String? = nil,
            includeItems: String? = nil,
            startPosition: String? = nil,
            subFolderDepth: String? = nil,
            template: String? = nil,
            userFilter: String? = nil
        ) {
            self.count = count
            self.include = include
            self.includeItems = includeItems
            self.startPosition = startPosition
            self.subFolderDepth = subFolderDepth
            self.template = template
            self.userFilter = userFilter
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Folders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fromDate: String?
        public var includeItems: String?
        public var ownerEmail: String?
        public var ownerName: String?
        public var searchText: String?
        public var startPosition: String?
        public var status: String?
        public var toDate: String?

        public init(
            fromDate: String? = nil,
            includeItems: String? = nil,
            ownerEmail: String? = nil,
            ownerName: String? = nil,
            searchText: String? = nil,
            startPosition: String? = nil,
            status: String? = nil,
            toDate: String? = nil
        ) {
            self.fromDate = fromDate
            self.includeItems = includeItems
            self.ownerEmail = ownerEmail
            self.ownerName = ownerName
            self.searchText = searchText
            self.startPosition = startPosition
            self.status = status
            self.toDate = toDate
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Folders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("envelopeIds")
        public var envelopeIds: [String]?
        public var folders: [Docusign.Esignature.Folder]?
        @Named("fromFolderId")
        public var fromFolderId: String?

        public init(envelopeIds: [String]? = nil, folders: [Docusign.Esignature.Folder]? = nil, fromFolderId: String? = nil) {
            self.envelopeIds = envelopeIds
            self.folders = folders
            self.fromFolderId = fromFolderId
        }
    }
}
