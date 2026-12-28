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

extension DocusignEsignatureContracts2.Accounts.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BccEmailArchives: BccEmailArchives.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BccEmailArchiveList
            func create(
                accountId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BccEmailArchive
            func get(
                accountId: String,
                bccEmailArchiveId: String,
                _ query: DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives.Request.GetQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BccEmailArchiveHistoryList
            func delete(accountId: String, bccEmailArchiveId: String) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "settings/bcc_email_archives"
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "settings/bcc_email_archives"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives.Request.Create.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "settings/bcc_email_archives"
        \.bccEmailArchiveId
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives.Request.GetQuery.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "settings/bcc_email_archives"
        \.bccEmailArchiveId
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var count: String?
        public var startPosition: String?

        public init(count: String? = nil, startPosition: String? = nil) {
            self.count = count
            self.startPosition = startPosition
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("bccEmailArchiveId")
        public var bccEmailArchiveId: String?
        public var created: String?
        @Named("createdBy")
        public var createdBy: Docusign.Esignature.UserInfo?
        public var email: String?
        @Named("emailNotificationId")
        public var emailNotificationId: String?
        public var modified: String?
        @Named("modifiedBy")
        public var modifiedBy: Docusign.Esignature.UserInfo?
        public var status: String?
        public var uri: String?

        @inline(never)
        public init(
            accountId: String? = nil,
            bccEmailArchiveId: String? = nil,
            created: String? = nil,
            createdBy: Docusign.Esignature.UserInfo? = nil,
            email: String? = nil,
            emailNotificationId: String? = nil,
            modified: String? = nil,
            modifiedBy: Docusign.Esignature.UserInfo? = nil,
            status: String? = nil,
            uri: String? = nil
        ) {
            self.accountId = accountId
            self.bccEmailArchiveId = bccEmailArchiveId
            self.created = created
            self.createdBy = createdBy
            self.email = email
            self.emailNotificationId = emailNotificationId
            self.modified = modified
            self.modifiedBy = modifiedBy
            self.status = status
            self.uri = uri
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var count: String?
        public var startPosition: String?

        public init(count: String? = nil, startPosition: String? = nil) {
            self.count = count
            self.startPosition = startPosition
        }
    }
}
