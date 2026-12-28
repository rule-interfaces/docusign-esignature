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

extension DocusignEsignatureContracts1.Accounts.Envelopes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Shared: Shared.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Envelopes.Shared.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopesInformation
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Shared: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Shared.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes/shared"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Envelopes.Shared.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Shared {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Shared.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var count: String?
        public var fromDate: String?
        public var include: String?
        public var order: String?
        public var orderBy: String?
        public var searchText: String?
        public var startPosition: String?
        public var status: String?
        public var toDate: String?

        public init(
            count: String? = nil,
            fromDate: String? = nil,
            include: String? = nil,
            order: String? = nil,
            orderBy: String? = nil,
            searchText: String? = nil,
            startPosition: String? = nil,
            status: String? = nil,
            toDate: String? = nil
        ) {
            self.count = count
            self.fromDate = fromDate
            self.include = include
            self.order = order
            self.orderBy = orderBy
            self.searchText = searchText
            self.startPosition = startPosition
            self.status = status
            self.toDate = toDate
        }
    }
}
