public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts2.Accounts.SigningGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, signingGroupId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.SigningGroupUsers
            func update(
                accountId: String,
                signingGroupId: String,
                _ request: DocusignEsignatureContracts2.Accounts.SigningGroups.Users.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.SigningGroupUsers
            func delete(
                accountId: String,
                signingGroupId: String,
                _ request: DocusignEsignatureContracts2.Accounts.SigningGroups.Users.Request.Delete
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.SigningGroupUsers
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.SigningGroups.Users: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.SigningGroups.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "signing_groups"
        \.signingGroupId
        "users"
    }
}

extension DocusignEsignatureContracts2.Accounts.SigningGroups.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "signing_groups"
        \.signingGroupId
        "users"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.SigningGroups.Users.Request.Update.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.SigningGroups.Users.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "signing_groups"
        \.signingGroupId
        "users"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.SigningGroups.Users.Request.Delete.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.SigningGroups.Users {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.SigningGroups.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var users: [Docusign.Esignature.SigningGroupUser]?

        public init(users: [Docusign.Esignature.SigningGroupUser]? = nil) {
            self.users = users
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.SigningGroups.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var users: [Docusign.Esignature.SigningGroupUser]?

        public init(users: [Docusign.Esignature.SigningGroupUser]? = nil) {
            self.users = users
        }
    }
}
