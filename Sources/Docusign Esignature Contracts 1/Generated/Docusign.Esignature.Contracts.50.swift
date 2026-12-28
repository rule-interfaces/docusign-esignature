import Coder_Macros
public import Docusign_Esignature_Types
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
    public struct Lock: Lock.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, envelopeId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeLocks
            func create(
                accountId: String,
                envelopeId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Lock.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeLocks
            func update(
                accountId: String,
                envelopeId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Lock.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeLocks
            func delete(accountId: String, envelopeId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeLocks
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Lock: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Lock.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "lock"
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Lock.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "lock"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Lock.Request.Create.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Lock.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("restapi/v2.1/accounts/{}/envelopes/transfer_rules/{}")
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "lock"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Lock.Request.Update.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Lock.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("restapi/v2.1/accounts/{}/envelopes/transfer_rules/{}")
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "lock"
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Lock {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Lock.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("lockDurationInSeconds")
        public var lockDurationInSeconds: String?
        @Named("lockedByApp")
        public var lockedByApp: String?
        @Named("lockType")
        public var lockType: String?
        @Named("templatePassword")
        public var templatePassword: String?
        @Named("useScratchPad")
        public var useScratchPad: String?

        public init(lockDurationInSeconds: String? = nil, lockedByApp: String? = nil, lockType: String? = nil, templatePassword: String? = nil, useScratchPad: String? = nil) {
            self.lockDurationInSeconds = lockDurationInSeconds
            self.lockedByApp = lockedByApp
            self.lockType = lockType
            self.templatePassword = templatePassword
            self.useScratchPad = useScratchPad
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Lock.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("lockDurationInSeconds")
        public var lockDurationInSeconds: String?
        @Named("lockedByApp")
        public var lockedByApp: String?
        @Named("lockType")
        public var lockType: String?
        @Named("templatePassword")
        public var templatePassword: String?
        @Named("useScratchPad")
        public var useScratchPad: String?

        public init(lockDurationInSeconds: String? = nil, lockedByApp: String? = nil, lockType: String? = nil, templatePassword: String? = nil, useScratchPad: String? = nil) {
            self.lockDurationInSeconds = lockDurationInSeconds
            self.lockedByApp = lockedByApp
            self.lockType = lockType
            self.templatePassword = templatePassword
            self.useScratchPad = useScratchPad
        }
    }
}
