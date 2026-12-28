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

extension DocusignEsignatureContracts3.Accounts.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CloudStorage: CloudStorage.Interface, Sendable {
        public protocol Interface {
            var folders: DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Folders { get }
            func list(
                accountId: String,
                userId: String,
                _ query: DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CloudStorageProviders
            func create(
                accountId: String,
                userId: String,
                _ request: DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CloudStorageProviders
            func delete(
                accountId: String,
                userId: String,
                _ request: DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Request.DeleteAccountIdUserIdRequest
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CloudStorageProviders
            func get(
                accountId: String,
                userId: String,
                serviceId: String,
                _ query: DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Request.GetQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CloudStorageProviders
            func delete(accountId: String, userId: String, serviceId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CloudStorageProviders
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.CloudStorage: HTTP.Interface {}

extension DocusignEsignatureContracts3.Accounts.Users.CloudStorage.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "cloud_storage"
        HTTP.Query.form(DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "cloud_storage"
        HTTP.Body.json(DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Request.Create.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.CloudStorage.DeleteAccountIdUserIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "cloud_storage"
        HTTP.Body.json(DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Request.DeleteAccountIdUserIdRequest.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "cloud_storage"
        \.serviceId
        HTTP.Query.form(DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Request.GetQuery.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.CloudStorage.DeleteAccountIdUserIdServiceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "cloud_storage"
        \.serviceId
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.CloudStorage {
    public enum Request {}
}

extension DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("redirectUrl")
        public var redirectUrl: String?

        public init(redirectUrl: String? = nil) {
            self.redirectUrl = redirectUrl
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("storageProviders")
        public var storageProviders: [Docusign.Esignature.CloudStorageProvider]?

        public init(storageProviders: [Docusign.Esignature.CloudStorageProvider]? = nil) {
            self.storageProviders = storageProviders
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccountIdUserIdRequest: Hashable, Sendable, JSON.Coded {
        @Named("storageProviders")
        public var storageProviders: [Docusign.Esignature.CloudStorageProvider]?

        public init(storageProviders: [Docusign.Esignature.CloudStorageProvider]? = nil) {
            self.storageProviders = storageProviders
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("redirectUrl")
        public var redirectUrl: String?

        public init(redirectUrl: String? = nil) {
            self.redirectUrl = redirectUrl
        }
    }
}
