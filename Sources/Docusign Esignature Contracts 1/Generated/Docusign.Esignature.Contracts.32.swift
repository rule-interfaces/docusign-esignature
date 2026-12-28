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

extension DocusignEsignatureContracts1.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomFields: CustomFields.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountCustomFields
            func create(
                accountId: String,
                _ query: DocusignEsignatureContracts1.Accounts.CustomFields.Request.CreateQuery,
                _ request: DocusignEsignatureContracts1.Accounts.CustomFields.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountCustomFields
            func update(
                accountId: String,
                customFieldId: String,
                _ query: DocusignEsignatureContracts1.Accounts.CustomFields.Request.UpdateQuery,
                _ request: DocusignEsignatureContracts1.Accounts.CustomFields.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountCustomFields
            func delete(accountId: String, customFieldId: String, _ query: DocusignEsignatureContracts1.Accounts.CustomFields.Request.DeleteQuery) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.CustomFields: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.CustomFields.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "custom_fields"
    }
}

extension DocusignEsignatureContracts1.Accounts.CustomFields.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "custom_fields"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.CustomFields.Request.CreateQuery.self)
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.CustomFields.Request.Create.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.CustomFields.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "custom_fields"
        \.customFieldId
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.CustomFields.Request.UpdateQuery.self)
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.CustomFields.Request.Update.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.CustomFields.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "custom_fields"
        \.customFieldId
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.CustomFields.Request.DeleteQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.CustomFields {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.CustomFields.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var applyToTemplates: String?

        public init(applyToTemplates: String? = nil) {
            self.applyToTemplates = applyToTemplates
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.CustomFields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("customFieldType")
        public var customFieldType: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("fieldId")
        public var fieldId: String?
        @Named("listItems")
        public var listItems: [String]?
        public var name: String?
        public var required: String?
        public var show: String?
        public var value: String?

        public init(
            customFieldType: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            fieldId: String? = nil,
            listItems: [String]? = nil,
            name: String? = nil,
            required: String? = nil,
            show: String? = nil,
            value: String? = nil
        ) {
            self.customFieldType = customFieldType
            self.errorDetails = errorDetails
            self.fieldId = fieldId
            self.listItems = listItems
            self.name = name
            self.required = required
            self.show = show
            self.value = value
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.CustomFields.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var applyToTemplates: String?

        public init(applyToTemplates: String? = nil) {
            self.applyToTemplates = applyToTemplates
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.CustomFields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("customFieldType")
        public var customFieldType: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("fieldId")
        public var fieldId: String?
        @Named("listItems")
        public var listItems: [String]?
        public var name: String?
        public var required: String?
        public var show: String?
        public var value: String?

        public init(
            customFieldType: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            fieldId: String? = nil,
            listItems: [String]? = nil,
            name: String? = nil,
            required: String? = nil,
            show: String? = nil,
            value: String? = nil
        ) {
            self.customFieldType = customFieldType
            self.errorDetails = errorDetails
            self.fieldId = fieldId
            self.listItems = listItems
            self.name = name
            self.required = required
            self.show = show
            self.value = value
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.CustomFields.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var applyToTemplates: String?

        public init(applyToTemplates: String? = nil) {
            self.applyToTemplates = applyToTemplates
        }
    }
}
