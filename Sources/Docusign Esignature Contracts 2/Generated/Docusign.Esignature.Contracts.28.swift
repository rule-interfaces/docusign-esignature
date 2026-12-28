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

extension DocusignEsignatureContracts2.Accounts.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomFields: CustomFields.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, templateId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CustomFields
            func create(
                accountId: String,
                templateId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.CustomFields.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CustomFields
            func update(
                accountId: String,
                templateId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.CustomFields.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CustomFields
            func delete(
                accountId: String,
                templateId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.CustomFields.Request.Delete
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CustomFields
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.CustomFields: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Templates.CustomFields.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "custom_fields"
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.CustomFields.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "custom_fields"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.CustomFields.Request.Create.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.CustomFields.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "custom_fields"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.CustomFields.Request.Update.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.CustomFields.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "custom_fields"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.CustomFields.Request.Delete.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.CustomFields {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Templates.CustomFields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("listCustomFields")
        public var listCustomFields: [Docusign.Esignature.ListCustomField]?
        @Named("textCustomFields")
        public var textCustomFields: [Docusign.Esignature.TextCustomField]?

        public init(listCustomFields: [Docusign.Esignature.ListCustomField]? = nil, textCustomFields: [Docusign.Esignature.TextCustomField]? = nil) {
            self.listCustomFields = listCustomFields
            self.textCustomFields = textCustomFields
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.CustomFields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("listCustomFields")
        public var listCustomFields: [Docusign.Esignature.ListCustomField]?
        @Named("textCustomFields")
        public var textCustomFields: [Docusign.Esignature.TextCustomField]?

        public init(listCustomFields: [Docusign.Esignature.ListCustomField]? = nil, textCustomFields: [Docusign.Esignature.TextCustomField]? = nil) {
            self.listCustomFields = listCustomFields
            self.textCustomFields = textCustomFields
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.CustomFields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("listCustomFields")
        public var listCustomFields: [Docusign.Esignature.ListCustomField]?
        @Named("textCustomFields")
        public var textCustomFields: [Docusign.Esignature.TextCustomField]?

        public init(listCustomFields: [Docusign.Esignature.ListCustomField]? = nil, textCustomFields: [Docusign.Esignature.TextCustomField]? = nil) {
            self.listCustomFields = listCustomFields
            self.textCustomFields = textCustomFields
        }
    }
}
