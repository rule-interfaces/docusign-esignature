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
    public struct BulkSendBatch: BulkSendBatch.Interface, Sendable {
        public protocol Interface {
            var envelopes: DocusignEsignatureContracts1.Accounts.BulkSendBatch.Envelopes { get }
            func list(
                accountId: String,
                _ query: DocusignEsignatureContracts1.Accounts.BulkSendBatch.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BulkSendBatchSummaries
            func get(accountId: String, bulkSendBatchId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BulkSendBatchStatus
            func update(
                accountId: String,
                bulkSendBatchId: String,
                _ request: DocusignEsignatureContracts1.Accounts.BulkSendBatch.Request.UpdateAccountIdBulkSendBatchIdRequest
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BulkSendBatchStatus
            func update(
                accountId: String,
                bulkSendBatchId: String,
                bulkAction: String,
                _ request: DocusignEsignatureContracts1.Accounts.BulkSendBatch.Request.UpdateAccountIdBulkSendBatchIdBulkAction
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BulkSendBatchStatus
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.BulkSendBatch: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.BulkSendBatch.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "bulk_send_batch"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.BulkSendBatch.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.BulkSendBatch.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "bulk_send_batch"
        \.bulkSendBatchId
    }
}

extension DocusignEsignatureContracts1.Accounts.BulkSendBatch.UpdateAccountIdBulkSendBatchIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "bulk_send_batch"
        \.bulkSendBatchId
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.BulkSendBatch.Request.UpdateAccountIdBulkSendBatchIdRequest.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.BulkSendBatch.UpdateAccountIdBulkSendBatchIdBulkAction: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "bulk_send_batch"
        \.bulkSendBatchId
        \.bulkAction
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.BulkSendBatch.Request.UpdateAccountIdBulkSendBatchIdBulkAction.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.BulkSendBatch {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.BulkSendBatch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var batchIds: String?
        public var count: String?
        public var fromDate: String?
        public var searchText: String?
        public var startPosition: String?
        public var status: String?
        public var toDate: String?
        public var userId: String?

        public init(
            batchIds: String? = nil,
            count: String? = nil,
            fromDate: String? = nil,
            searchText: String? = nil,
            startPosition: String? = nil,
            status: String? = nil,
            toDate: String? = nil,
            userId: String? = nil
        ) {
            self.batchIds = batchIds
            self.count = count
            self.fromDate = fromDate
            self.searchText = searchText
            self.startPosition = startPosition
            self.status = status
            self.toDate = toDate
            self.userId = userId
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.BulkSendBatch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdBulkSendBatchIdRequest: Hashable, Sendable, JSON.Coded {
        @Named("batchName")
        public var batchName: String?

        public init(batchName: String? = nil) {
            self.batchName = batchName
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.BulkSendBatch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdBulkSendBatchIdBulkAction: Hashable, Sendable, JSON.Coded {
        public var action: String?
        public var notification: Docusign.Esignature.Notification?
        @Named("voidReason")
        public var voidReason: String?

        public init(action: String? = nil, notification: Docusign.Esignature.Notification? = nil, voidReason: String? = nil) {
            self.action = action
            self.notification = notification
            self.voidReason = voidReason
        }
    }
}
