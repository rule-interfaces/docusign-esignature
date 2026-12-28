import Coder_Macros
public import Docusign_Esignature_Types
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

extension DocusignEsignatureContracts1.Accounts.Envelopes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func update(
                accountId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Envelopes.Status.Request.UpdateQuery,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Status.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopesInformation
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Status: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Status.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes/status"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Envelopes.Status.Request.UpdateQuery.self)
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Status.Request.Update.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Status {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var acStatus: String?
        public var block: String?
        public var count: String?
        public var email: String?
        public var envelopeIds: String?
        public var fromDate: String?
        public var fromToStatus: String?
        public var startPosition: String?
        public var status: String?
        public var toDate: String?
        public var transactionIds: String?
        public var userName: String?

        public init(
            acStatus: String? = nil,
            block: String? = nil,
            count: String? = nil,
            email: String? = nil,
            envelopeIds: String? = nil,
            fromDate: String? = nil,
            fromToStatus: String? = nil,
            startPosition: String? = nil,
            status: String? = nil,
            toDate: String? = nil,
            transactionIds: String? = nil,
            userName: String? = nil
        ) {
            self.acStatus = acStatus
            self.block = block
            self.count = count
            self.email = email
            self.envelopeIds = envelopeIds
            self.fromDate = fromDate
            self.fromToStatus = fromToStatus
            self.startPosition = startPosition
            self.status = status
            self.toDate = toDate
            self.transactionIds = transactionIds
            self.userName = userName
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("envelopeIds")
        public var envelopeIds: [String]?
        @Named("transactionIds")
        public var transactionIds: [String]?

        public init(envelopeIds: [String]? = nil, transactionIds: [String]? = nil) {
            self.envelopeIds = envelopeIds
            self.transactionIds = transactionIds
        }
    }
}
