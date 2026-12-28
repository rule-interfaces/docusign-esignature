import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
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
    public struct EmailSettings: EmailSettings.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, envelopeId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EmailSettings
            func create(
                accountId: String,
                envelopeId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.EmailSettings.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EmailSettings
            func update(
                accountId: String,
                envelopeId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.EmailSettings.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EmailSettings
            func delete(accountId: String, envelopeId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EmailSettings
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.EmailSettings: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.EmailSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "email_settings"
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.EmailSettings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "email_settings"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.EmailSettings.Request.Create.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.EmailSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("restapi/v2.1/accounts/{}/envelopes/transfer_rules/{}")
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "email_settings"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.EmailSettings.Request.Update.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.EmailSettings.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("restapi/v2.1/accounts/{}/envelopes/transfer_rules/{}")
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "email_settings"
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.EmailSettings {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.EmailSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("bccEmailAddresses")
        public var bccEmailAddresses: [Docusign.Esignature.BccEmailAddress]?
        @Named("replyEmailAddressOverride")
        public var replyEmailAddressOverride: String?
        @Named("replyEmailNameOverride")
        public var replyEmailNameOverride: String?

        public init(bccEmailAddresses: [Docusign.Esignature.BccEmailAddress]? = nil, replyEmailAddressOverride: String? = nil, replyEmailNameOverride: String? = nil) {
            self.bccEmailAddresses = bccEmailAddresses
            self.replyEmailAddressOverride = replyEmailAddressOverride
            self.replyEmailNameOverride = replyEmailNameOverride
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.EmailSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("bccEmailAddresses")
        public var bccEmailAddresses: [Docusign.Esignature.BccEmailAddress]?
        @Named("replyEmailAddressOverride")
        public var replyEmailAddressOverride: String?
        @Named("replyEmailNameOverride")
        public var replyEmailNameOverride: String?

        public init(bccEmailAddresses: [Docusign.Esignature.BccEmailAddress]? = nil, replyEmailAddressOverride: String? = nil, replyEmailNameOverride: String? = nil) {
            self.bccEmailAddresses = bccEmailAddresses
            self.replyEmailAddressOverride = replyEmailAddressOverride
            self.replyEmailNameOverride = replyEmailNameOverride
        }
    }
}
