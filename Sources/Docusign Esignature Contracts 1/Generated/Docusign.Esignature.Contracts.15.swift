import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts1.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkSendLists: BulkSendLists.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BulkSendingListSummaries
            func create(
                accountId: String,
                _ request: DocusignEsignatureContracts1.Accounts.BulkSendLists.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BulkSendingList
            func get(accountId: String, bulkSendListId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BulkSendingList
            func update(
                accountId: String,
                bulkSendListId: String,
                _ request: DocusignEsignatureContracts1.Accounts.BulkSendLists.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BulkSendingList
            func delete(accountId: String, bulkSendListId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BulkSendingListSummaries
            func send(
                accountId: String,
                bulkSendListId: String,
                _ request: DocusignEsignatureContracts1.Accounts.BulkSendLists.Request.Send
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BulkSendResponse
            func test(
                accountId: String,
                bulkSendListId: String,
                _ request: DocusignEsignatureContracts1.Accounts.BulkSendLists.Request.Test
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BulkSendTestResponse
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.BulkSendLists: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.BulkSendLists.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "bulk_send_lists"
    }
}

extension DocusignEsignatureContracts1.Accounts.BulkSendLists.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "bulk_send_lists"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.BulkSendLists.Request.Create.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.BulkSendLists.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "bulk_send_lists"
        \.bulkSendListId
    }
}

extension DocusignEsignatureContracts1.Accounts.BulkSendLists.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "bulk_send_lists"
        \.bulkSendListId
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.BulkSendLists.Request.Update.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.BulkSendLists.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "bulk_send_lists"
        \.bulkSendListId
    }
}

extension DocusignEsignatureContracts1.Accounts.BulkSendLists.Send: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "bulk_send_lists"
        \.bulkSendListId
        "send"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.BulkSendLists.Request.Send.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.BulkSendLists.Test: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "bulk_send_lists"
        \.bulkSendListId
        "test"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.BulkSendLists.Request.Test.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.BulkSendLists {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.BulkSendLists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("bulkCopies")
        public var bulkCopies: [Docusign.Esignature.BulkSendingCopy]?
        @Named("listId")
        public var listId: String?
        public var name: String?

        public init(bulkCopies: [Docusign.Esignature.BulkSendingCopy]? = nil, listId: String? = nil, name: String? = nil) {
            self.bulkCopies = bulkCopies
            self.listId = listId
            self.name = name
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.BulkSendLists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("bulkCopies")
        public var bulkCopies: [Docusign.Esignature.BulkSendingCopy]?
        @Named("listId")
        public var listId: String?
        public var name: String?

        public init(bulkCopies: [Docusign.Esignature.BulkSendingCopy]? = nil, listId: String? = nil, name: String? = nil) {
            self.bulkCopies = bulkCopies
            self.listId = listId
            self.name = name
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.BulkSendLists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Send: Hashable, Sendable, JSON.Coded {
        @Named("batchName")
        public var batchName: String?
        @Named("envelopeOrTemplateId")
        public var envelopeOrTemplateId: String?

        public init(batchName: String? = nil, envelopeOrTemplateId: String? = nil) {
            self.batchName = batchName
            self.envelopeOrTemplateId = envelopeOrTemplateId
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.BulkSendLists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Test: Hashable, Sendable, JSON.Coded {
        @Named("batchName")
        public var batchName: String?
        @Named("envelopeOrTemplateId")
        public var envelopeOrTemplateId: String?

        public init(batchName: String? = nil, envelopeOrTemplateId: String? = nil) {
            self.batchName = batchName
            self.envelopeOrTemplateId = envelopeOrTemplateId
        }
    }
}
