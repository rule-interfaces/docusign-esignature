import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3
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
    public struct SigningGroups: SigningGroups.Interface, Sendable {
        public protocol Interface {
            var users: DocusignEsignatureContracts2.Accounts.SigningGroups.Users { get }
            func list(
                accountId: String,
                _ query: DocusignEsignatureContracts2.Accounts.SigningGroups.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.SigningGroupInformation
            func create(
                accountId: String,
                _ request: DocusignEsignatureContracts2.Accounts.SigningGroups.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.SigningGroupInformation
            func update(
                accountId: String,
                _ request: DocusignEsignatureContracts2.Accounts.SigningGroups.Request.UpdateAccountIdRequest
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.SigningGroupInformation
            func delete(
                accountId: String,
                _ request: DocusignEsignatureContracts2.Accounts.SigningGroups.Request.Delete
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.SigningGroupInformation
            func get(accountId: String, signingGroupId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.SigningGroup
            func update(
                accountId: String,
                signingGroupId: String,
                _ request: DocusignEsignatureContracts2.Accounts.SigningGroups.Request.UpdateAccountIdSigningGroupId
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.SigningGroup
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.SigningGroups: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.SigningGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "signing_groups"
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.SigningGroups.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.SigningGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "signing_groups"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.SigningGroups.Request.Create.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.SigningGroups.UpdateAccountIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "signing_groups"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.SigningGroups.Request.UpdateAccountIdRequest.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.SigningGroups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "signing_groups"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.SigningGroups.Request.Delete.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.SigningGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "signing_groups"
        \.signingGroupId
    }
}

extension DocusignEsignatureContracts2.Accounts.SigningGroups.UpdateAccountIdSigningGroupId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "signing_groups"
        \.signingGroupId
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.SigningGroups.Request.UpdateAccountIdSigningGroupId.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.SigningGroups {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.SigningGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var groupType: String?
        public var includeUsers: String?

        public init(groupType: String? = nil, includeUsers: String? = nil) {
            self.groupType = groupType
            self.includeUsers = includeUsers
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.SigningGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var groups: [Docusign.Esignature.SigningGroup]?

        public init(groups: [Docusign.Esignature.SigningGroup]? = nil) {
            self.groups = groups
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.SigningGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdRequest: Hashable, Sendable, JSON.Coded {
        public var groups: [Docusign.Esignature.SigningGroup]?

        public init(groups: [Docusign.Esignature.SigningGroup]? = nil) {
            self.groups = groups
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.SigningGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var groups: [Docusign.Esignature.SigningGroup]?

        public init(groups: [Docusign.Esignature.SigningGroup]? = nil) {
            self.groups = groups
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.SigningGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdSigningGroupId: Hashable, Sendable, JSON.Coded {
        public var created: String?
        @Named("createdBy")
        public var createdBy: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("groupEmail")
        public var groupEmail: String?
        @Named("groupName")
        public var groupName: String?
        @Named("groupType")
        public var groupType: String?
        public var modified: String?
        @Named("modifiedBy")
        public var modifiedBy: String?
        @Named("signingGroupId")
        public var signingGroupId: String?
        public var users: [Docusign.Esignature.SigningGroupUser]?

        public init(
            created: String? = nil,
            createdBy: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            groupEmail: String? = nil,
            groupName: String? = nil,
            groupType: String? = nil,
            modified: String? = nil,
            modifiedBy: String? = nil,
            signingGroupId: String? = nil,
            users: [Docusign.Esignature.SigningGroupUser]? = nil
        ) {
            self.created = created
            self.createdBy = createdBy
            self.errorDetails = errorDetails
            self.groupEmail = groupEmail
            self.groupName = groupName
            self.groupType = groupType
            self.modified = modified
            self.modifiedBy = modifiedBy
            self.signingGroupId = signingGroupId
            self.users = users
        }
    }
}
