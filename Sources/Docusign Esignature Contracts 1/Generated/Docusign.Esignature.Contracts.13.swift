public import Docusign_Esignature_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts1.Accounts.BulkSendBatch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Envelopes: Envelopes.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                bulkSendBatchId: String,
                _ query: DocusignEsignatureContracts1.Accounts.BulkSendBatch.Envelopes.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopesInformation
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.BulkSendBatch.Envelopes: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.BulkSendBatch.Envelopes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "bulk_send_batch"
        \.bulkSendBatchId
        "envelopes"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.BulkSendBatch.Envelopes.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.BulkSendBatch.Envelopes {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.BulkSendBatch.Envelopes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var count: String?
        public var include: String?
        public var order: String?
        public var orderBy: String?
        public var searchText: String?
        public var startPosition: String?
        public var status: String?

        public init(count: String? = nil, include: String? = nil, order: String? = nil, orderBy: String? = nil, searchText: String? = nil, startPosition: String? = nil, status: String? = nil) {
            self.count = count
            self.include = include
            self.order = order
            self.orderBy = orderBy
            self.searchText = searchText
            self.startPosition = startPosition
            self.status = status
        }
    }
}
