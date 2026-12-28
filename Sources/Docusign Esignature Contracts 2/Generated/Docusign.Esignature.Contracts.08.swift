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
    public struct PermissionProfiles: PermissionProfiles.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PermissionProfileInformation
            func create(
                accountId: String,
                _ query: DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request.CreateQuery,
                _ request: DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PermissionProfile
            func get(
                accountId: String,
                permissionProfileId: String,
                _ query: DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request.GetQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PermissionProfile
            func update(
                accountId: String,
                permissionProfileId: String,
                _ query: DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request.UpdateQuery,
                _ request: DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PermissionProfile
            func delete(accountId: String, permissionProfileId: String, _ query: DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request.DeleteQuery) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.PermissionProfiles: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.PermissionProfiles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "permission_profiles"
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.PermissionProfiles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "permission_profiles"
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request.CreateQuery.self)
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request.Create.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.PermissionProfiles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "permission_profiles"
        \.permissionProfileId
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request.GetQuery.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.PermissionProfiles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "permission_profiles"
        \.permissionProfileId
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request.UpdateQuery.self)
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request.Update.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.PermissionProfiles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "permission_profiles"
        \.permissionProfileId
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request.DeleteQuery.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.PermissionProfiles {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("modifiedByUsername")
        public var modifiedByUsername: String?
        @Named("modifiedDateTime")
        public var modifiedDateTime: String?
        @Named("permissionProfileId")
        public var permissionProfileId: String?
        @Named("permissionProfileName")
        public var permissionProfileName: String?
        public var settings: Docusign.Esignature.Indirect<Docusign.Esignature.AccountRoleSettings>?
        @Named("userCount")
        public var userCount: String?
        public var users: [Docusign.Esignature.UserInformation]?

        public init(
            modifiedByUsername: String? = nil,
            modifiedDateTime: String? = nil,
            permissionProfileId: String? = nil,
            permissionProfileName: String? = nil,
            settings: Docusign.Esignature.Indirect<Docusign.Esignature.AccountRoleSettings>? = nil,
            userCount: String? = nil,
            users: [Docusign.Esignature.UserInformation]? = nil
        ) {
            self.modifiedByUsername = modifiedByUsername
            self.modifiedDateTime = modifiedDateTime
            self.permissionProfileId = permissionProfileId
            self.permissionProfileName = permissionProfileName
            self.settings = settings
            self.userCount = userCount
            self.users = users
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("modifiedByUsername")
        public var modifiedByUsername: String?
        @Named("modifiedDateTime")
        public var modifiedDateTime: String?
        @Named("permissionProfileId")
        public var permissionProfileId: String?
        @Named("permissionProfileName")
        public var permissionProfileName: String?
        public var settings: Docusign.Esignature.Indirect<Docusign.Esignature.AccountRoleSettings>?
        @Named("userCount")
        public var userCount: String?
        public var users: [Docusign.Esignature.UserInformation]?

        public init(
            modifiedByUsername: String? = nil,
            modifiedDateTime: String? = nil,
            permissionProfileId: String? = nil,
            permissionProfileName: String? = nil,
            settings: Docusign.Esignature.Indirect<Docusign.Esignature.AccountRoleSettings>? = nil,
            userCount: String? = nil,
            users: [Docusign.Esignature.UserInformation]? = nil
        ) {
            self.modifiedByUsername = modifiedByUsername
            self.modifiedDateTime = modifiedDateTime
            self.permissionProfileId = permissionProfileId
            self.permissionProfileName = permissionProfileName
            self.settings = settings
            self.userCount = userCount
            self.users = users
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var moveUsersTo: String?

        public init(moveUsersTo: String? = nil) {
            self.moveUsersTo = moveUsersTo
        }
    }
}
