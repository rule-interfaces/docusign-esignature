import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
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
    public struct SharedAccess: SharedAccess.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: DocusignEsignatureContracts2.Accounts.SharedAccess.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountSharedAccess
            func update(
                accountId: String,
                _ query: DocusignEsignatureContracts2.Accounts.SharedAccess.Request.UpdateQuery,
                _ request: DocusignEsignatureContracts2.Accounts.SharedAccess.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountSharedAccess
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.SharedAccess: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.SharedAccess.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "shared_access"
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.SharedAccess.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.SharedAccess.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "shared_access"
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.SharedAccess.Request.UpdateQuery.self)
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.SharedAccess.Request.Update.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.SharedAccess {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.SharedAccess.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var count: String?
        public var envelopesNotSharedUserStatus: String?
        public var folderIds: String?
        public var itemType: String?
        public var searchText: String?
        public var shared: String?
        public var startPosition: String?
        public var userIds: String?

        public init(
            count: String? = nil,
            envelopesNotSharedUserStatus: String? = nil,
            folderIds: String? = nil,
            itemType: String? = nil,
            searchText: String? = nil,
            shared: String? = nil,
            startPosition: String? = nil,
            userIds: String? = nil
        ) {
            self.count = count
            self.envelopesNotSharedUserStatus = envelopesNotSharedUserStatus
            self.folderIds = folderIds
            self.itemType = itemType
            self.searchText = searchText
            self.shared = shared
            self.startPosition = startPosition
            self.userIds = userIds
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.SharedAccess.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var itemType: String?
        public var preserveExistingSharedAccess: String?
        public var userIds: String?

        public init(itemType: String? = nil, preserveExistingSharedAccess: String? = nil, userIds: String? = nil) {
            self.itemType = itemType
            self.preserveExistingSharedAccess = preserveExistingSharedAccess
            self.userIds = userIds
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.SharedAccess.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("endPosition")
        public var endPosition: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("nextUri")
        public var nextUri: String?
        @Named("previousUri")
        public var previousUri: String?
        @Named("resultSetSize")
        public var resultSetSize: String?
        @Named("sharedAccess")
        public var sharedAccess: [Docusign.Esignature.MemberSharedItems]?
        @Named("startPosition")
        public var startPosition: String?
        @Named("totalSetSize")
        public var totalSetSize: String?

        public init(
            accountId: String? = nil,
            endPosition: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            nextUri: String? = nil,
            previousUri: String? = nil,
            resultSetSize: String? = nil,
            sharedAccess: [Docusign.Esignature.MemberSharedItems]? = nil,
            startPosition: String? = nil,
            totalSetSize: String? = nil
        ) {
            self.accountId = accountId
            self.endPosition = endPosition
            self.errorDetails = errorDetails
            self.nextUri = nextUri
            self.previousUri = previousUri
            self.resultSetSize = resultSetSize
            self.sharedAccess = sharedAccess
            self.startPosition = startPosition
            self.totalSetSize = totalSetSize
        }
    }
}
