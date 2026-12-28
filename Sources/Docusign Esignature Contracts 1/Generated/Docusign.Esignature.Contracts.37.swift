import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts1.Accounts.Envelopes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomFields: CustomFields.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, envelopeId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CustomFieldsEnvelope
            func create(
                accountId: String,
                envelopeId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeCustomFields
            func update(
                accountId: String,
                envelopeId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeCustomFields
            func delete(
                accountId: String,
                envelopeId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields.Request.Delete
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeCustomFields
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "custom_fields"
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "custom_fields"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields.Request.Create.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("restapi/v2.1/accounts/{}/envelopes/transfer_rules/{}")
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "custom_fields"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields.Request.Update.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("restapi/v2.1/accounts/{}/envelopes/transfer_rules/{}")
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "custom_fields"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields.Request.Delete.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields.Request {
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

extension DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields.Request {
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

extension DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields.Request {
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
