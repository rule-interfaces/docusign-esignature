import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_2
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
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var brands: DocusignEsignatureContracts2.Accounts.Groups.Brands { get }
            var users: DocusignEsignatureContracts2.Accounts.Groups.Users { get }
            func list(accountId: String, _ query: DocusignEsignatureContracts2.Accounts.Groups.Request.ListQuery) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.GroupInformation
            func create(accountId: String, _ request: DocusignEsignatureContracts2.Accounts.Groups.Request.Create) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.GroupInformation
            func update(accountId: String, _ request: DocusignEsignatureContracts2.Accounts.Groups.Request.Update) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.GroupInformation
            func delete(accountId: String, _ request: DocusignEsignatureContracts2.Accounts.Groups.Request.Delete) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.GroupInformation
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Groups: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "groups"
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.Groups.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Groups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "groups"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Groups.Request.Create.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Groups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "groups"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Groups.Request.Update.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Groups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "groups"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Groups.Request.Delete.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Groups {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var count: String?
        public var groupType: String?
        public var includeUsercount: String?
        public var searchText: String?
        public var startPosition: String?

        public init(count: String? = nil, groupType: String? = nil, includeUsercount: String? = nil, searchText: String? = nil, startPosition: String? = nil) {
            self.count = count
            self.groupType = groupType
            self.includeUsercount = includeUsercount
            self.searchText = searchText
            self.startPosition = startPosition
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("endPosition")
        public var endPosition: String?
        public var groups: [Docusign.Esignature.Group]?
        @Named("nextUri")
        public var nextUri: String?
        @Named("previousUri")
        public var previousUri: String?
        @Named("resultSetSize")
        public var resultSetSize: String?
        @Named("startPosition")
        public var startPosition: String?
        @Named("totalSetSize")
        public var totalSetSize: String?

        public init(
            endPosition: String? = nil,
            groups: [Docusign.Esignature.Group]? = nil,
            nextUri: String? = nil,
            previousUri: String? = nil,
            resultSetSize: String? = nil,
            startPosition: String? = nil,
            totalSetSize: String? = nil
        ) {
            self.endPosition = endPosition
            self.groups = groups
            self.nextUri = nextUri
            self.previousUri = previousUri
            self.resultSetSize = resultSetSize
            self.startPosition = startPosition
            self.totalSetSize = totalSetSize
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("endPosition")
        public var endPosition: String?
        public var groups: [Docusign.Esignature.Group]?
        @Named("nextUri")
        public var nextUri: String?
        @Named("previousUri")
        public var previousUri: String?
        @Named("resultSetSize")
        public var resultSetSize: String?
        @Named("startPosition")
        public var startPosition: String?
        @Named("totalSetSize")
        public var totalSetSize: String?

        public init(
            endPosition: String? = nil,
            groups: [Docusign.Esignature.Group]? = nil,
            nextUri: String? = nil,
            previousUri: String? = nil,
            resultSetSize: String? = nil,
            startPosition: String? = nil,
            totalSetSize: String? = nil
        ) {
            self.endPosition = endPosition
            self.groups = groups
            self.nextUri = nextUri
            self.previousUri = previousUri
            self.resultSetSize = resultSetSize
            self.startPosition = startPosition
            self.totalSetSize = totalSetSize
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("endPosition")
        public var endPosition: String?
        public var groups: [Docusign.Esignature.Group]?
        @Named("nextUri")
        public var nextUri: String?
        @Named("previousUri")
        public var previousUri: String?
        @Named("resultSetSize")
        public var resultSetSize: String?
        @Named("startPosition")
        public var startPosition: String?
        @Named("totalSetSize")
        public var totalSetSize: String?

        public init(
            endPosition: String? = nil,
            groups: [Docusign.Esignature.Group]? = nil,
            nextUri: String? = nil,
            previousUri: String? = nil,
            resultSetSize: String? = nil,
            startPosition: String? = nil,
            totalSetSize: String? = nil
        ) {
            self.endPosition = endPosition
            self.groups = groups
            self.nextUri = nextUri
            self.previousUri = previousUri
            self.resultSetSize = resultSetSize
            self.startPosition = startPosition
            self.totalSetSize = totalSetSize
        }
    }
}
