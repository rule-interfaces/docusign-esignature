import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts2.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FavoriteTemplates: FavoriteTemplates.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.FavoriteTemplatesInfo
            func update(
                accountId: String,
                _ request: DocusignEsignatureContracts2.Accounts.FavoriteTemplates.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.FavoriteTemplatesInfo
            func delete(
                accountId: String,
                _ request: DocusignEsignatureContracts2.Accounts.FavoriteTemplates.Request.Delete
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.FavoriteTemplatesInfo
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.FavoriteTemplates: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.FavoriteTemplates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "favorite_templates"
    }
}

extension DocusignEsignatureContracts2.Accounts.FavoriteTemplates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "favorite_templates"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.FavoriteTemplates.Request.Update.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.FavoriteTemplates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "favorite_templates"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.FavoriteTemplates.Request.Delete.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.FavoriteTemplates {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.FavoriteTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("favoriteTemplates")
        public var favoriteTemplates: [Docusign.Esignature.FavoriteTemplatesContentItem]?
        @Named("templatesUpdatedCount")
        public var templatesUpdatedCount: Int32?

        public init(errorDetails: Docusign.Esignature.ErrorDetails? = nil, favoriteTemplates: [Docusign.Esignature.FavoriteTemplatesContentItem]? = nil, templatesUpdatedCount: Int32? = nil) {
            self.errorDetails = errorDetails
            self.favoriteTemplates = favoriteTemplates
            self.templatesUpdatedCount = templatesUpdatedCount
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.FavoriteTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("favoriteTemplates")
        public var favoriteTemplates: [Docusign.Esignature.FavoriteTemplatesContentItem]?
        @Named("templatesUpdatedCount")
        public var templatesUpdatedCount: Int32?

        public init(errorDetails: Docusign.Esignature.ErrorDetails? = nil, favoriteTemplates: [Docusign.Esignature.FavoriteTemplatesContentItem]? = nil, templatesUpdatedCount: Int32? = nil) {
            self.errorDetails = errorDetails
            self.favoriteTemplates = favoriteTemplates
            self.templatesUpdatedCount = templatesUpdatedCount
        }
    }
}
