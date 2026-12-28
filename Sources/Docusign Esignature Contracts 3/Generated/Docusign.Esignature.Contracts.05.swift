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
import JSON

extension DocusignEsignatureContracts3.Accounts.Users.CloudStorage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Folders: Folders.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                userId: String,
                serviceId: String,
                _ query: DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Folders.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ExternalFolder
            func get(
                accountId: String,
                userId: String,
                serviceId: String,
                folderId: String,
                _ query: DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Folders.Request.GetQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ExternalFolder
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Folders: HTTP.Interface {}

extension DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Folders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "cloud_storage"
        \.serviceId
        "folders"
        HTTP.Query.form(DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Folders.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Folders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "cloud_storage"
        \.serviceId
        "folders"
        \.folderId
        HTTP.Query.form(DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Folders.Request.GetQuery.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Folders {
    public enum Request {}
}

extension DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Folders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cloudStorageFolderPath: String?
        public var count: String?
        public var order: String?
        public var orderBy: String?
        public var searchText: String?
        public var startPosition: String?

        public init(cloudStorageFolderPath: String? = nil, count: String? = nil, order: String? = nil, orderBy: String? = nil, searchText: String? = nil, startPosition: String? = nil) {
            self.cloudStorageFolderPath = cloudStorageFolderPath
            self.count = count
            self.order = order
            self.orderBy = orderBy
            self.searchText = searchText
            self.startPosition = startPosition
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.CloudStorage.Folders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var cloudStorageFolderPath: String?
        public var cloudStorageFolderidPlain: String?
        public var count: String?
        public var order: String?
        public var orderBy: String?
        public var searchText: String?
        public var skyDriveSkipToken: String?
        public var startPosition: String?

        public init(
            cloudStorageFolderPath: String? = nil,
            cloudStorageFolderidPlain: String? = nil,
            count: String? = nil,
            order: String? = nil,
            orderBy: String? = nil,
            searchText: String? = nil,
            skyDriveSkipToken: String? = nil,
            startPosition: String? = nil
        ) {
            self.cloudStorageFolderPath = cloudStorageFolderPath
            self.cloudStorageFolderidPlain = cloudStorageFolderidPlain
            self.count = count
            self.order = order
            self.orderBy = orderBy
            self.searchText = searchText
            self.skyDriveSkipToken = skyDriveSkipToken
            self.startPosition = startPosition
        }
    }
}
