import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts2.Accounts.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lock: Lock.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, templateId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.LockInformation
            func create(
                accountId: String,
                templateId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Lock.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.LockInformation
            func update(
                accountId: String,
                templateId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Lock.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.LockInformation
            func delete(
                accountId: String,
                templateId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Lock.Request.Delete
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.LockInformation
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Lock: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Templates.Lock.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "lock"
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Lock.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "lock"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Lock.Request.Create.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Lock.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "lock"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Lock.Request.Update.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Lock.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "lock"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Lock.Request.Delete.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Lock {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Templates.Lock.Request {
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

extension DocusignEsignatureContracts2.Accounts.Templates.Lock.Request {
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

extension DocusignEsignatureContracts2.Accounts.Templates.Lock.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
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
