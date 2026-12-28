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

extension DocusignEsignatureContracts1.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contacts: Contacts.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Contacts.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ContactUpdateResponse
            func update(
                accountId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Contacts.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ContactUpdateResponse
            func delete(
                accountId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Contacts.Request.DeleteAccountIdRequest
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ContactUpdateResponse
            func get(
                accountId: String,
                contactId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Contacts.Request.GetQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ContactGetResponse
            func delete(accountId: String, contactId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ContactUpdateResponse
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Contacts: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Contacts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "contacts"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Contacts.Request.Create.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Contacts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "contacts"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Contacts.Request.Update.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Contacts.DeleteAccountIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "contacts"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Contacts.Request.DeleteAccountIdRequest.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Contacts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "contacts"
        \.contactId
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Contacts.Request.GetQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Contacts.DeleteAccountIdContactId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "contacts"
        \.contactId
    }
}

extension DocusignEsignatureContracts1.Accounts.Contacts {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Contacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("contactList")
        public var contactList: [Docusign.Esignature.Contact]?

        public init(contactList: [Docusign.Esignature.Contact]? = nil) {
            self.contactList = contactList
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Contacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("contactList")
        public var contactList: [Docusign.Esignature.Contact]?

        public init(contactList: [Docusign.Esignature.Contact]? = nil) {
            self.contactList = contactList
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Contacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccountIdRequest: Hashable, Sendable, JSON.Coded {
        @Named("contactList")
        public var contactList: [Docusign.Esignature.Contact]?

        public init(contactList: [Docusign.Esignature.Contact]? = nil) {
            self.contactList = contactList
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Contacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var cloudProvider: String?

        public init(cloudProvider: String? = nil) {
            self.cloudProvider = cloudProvider
        }
    }
}
