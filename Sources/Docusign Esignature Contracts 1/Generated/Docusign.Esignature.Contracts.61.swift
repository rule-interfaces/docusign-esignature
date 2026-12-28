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
    public struct Shares: Shares.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, envelopeId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopesSharesResponse
            func create(
                accountId: String,
                envelopeId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Shares.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopesSharesResponse
            func update(
                accountId: String,
                envelopeId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Shares.Request.UpdateAccountIdEnvelopeIdRequest
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopesSharesResponse
            func delete(
                accountId: String,
                envelopeId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Shares.Request.DeleteAccountIdEnvelopeIdRequest
            ) async throws(Docusign.Esignature.Failure)
            func get(accountId: String, envelopeId: String, shareId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopesShareResponse
            func update(
                accountId: String,
                envelopeId: String,
                shareId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Shares.Request.UpdateAccountIdEnvelopeIdShareId
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopesShareResponse
            func delete(accountId: String, envelopeId: String, shareId: String) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Shares: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Shares.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "shares"
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Shares.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "shares"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Shares.Request.Create.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Shares.UpdateAccountIdEnvelopeIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("restapi/v2.1/accounts/{}/envelopes/transfer_rules/{}")
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "shares"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Shares.Request.UpdateAccountIdEnvelopeIdRequest.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Shares.DeleteAccountIdEnvelopeIdRequest: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("restapi/v2.1/accounts/{}/envelopes/transfer_rules/{}")
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "shares"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Shares.Request.DeleteAccountIdEnvelopeIdRequest.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Shares.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "shares"
        \.shareId
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Shares.UpdateAccountIdEnvelopeIdShareId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "shares"
        \.shareId
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Shares.Request.UpdateAccountIdEnvelopeIdShareId.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Shares.DeleteAccountIdEnvelopeIdShareId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "shares"
        \.shareId
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Shares {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Shares.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var shares: [Docusign.Esignature.EnvelopesShareRequest]?

        public init(shares: [Docusign.Esignature.EnvelopesShareRequest]? = nil) {
            self.shares = shares
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Shares.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdEnvelopeIdRequest: Hashable, Sendable, JSON.Coded {
        public var shares: [Docusign.Esignature.EnvelopesShareRequest]?

        public init(shares: [Docusign.Esignature.EnvelopesShareRequest]? = nil) {
            self.shares = shares
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Shares.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccountIdEnvelopeIdRequest: Hashable, Sendable, JSON.Coded {
        public var shares: [Docusign.Esignature.EnvelopesShareRequest]?

        public init(shares: [Docusign.Esignature.EnvelopesShareRequest]? = nil) {
            self.shares = shares
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Shares.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdEnvelopeIdShareId: Hashable, Sendable, JSON.Coded {
        @Named("customMessage")
        public var customMessage: String?
        public var permission: String?

        public init(customMessage: String? = nil, permission: String? = nil) {
            self.customMessage = customMessage
            self.permission = permission
        }
    }
}
