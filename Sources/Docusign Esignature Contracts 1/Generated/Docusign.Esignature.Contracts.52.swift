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
import JSON

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConsumerDisclosure: ConsumerDisclosure.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                envelopeId: String,
                recipientId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.ConsumerDisclosure.Request.GetAccountIdEnvelopeIdRecipientIdQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConsumerDisclosure
            func get(
                accountId: String,
                envelopeId: String,
                recipientId: String,
                langCode: String,
                _ query: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.ConsumerDisclosure.Request.GetAccountIdEnvelopeIdRecipientIdLangCodeQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConsumerDisclosure
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.ConsumerDisclosure: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.ConsumerDisclosure.GetAccountIdEnvelopeIdRecipientIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "recipients"
        \.recipientId
        "consumer_disclosure"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.ConsumerDisclosure.Request.GetAccountIdEnvelopeIdRecipientIdQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.ConsumerDisclosure.GetAccountIdEnvelopeIdRecipientIdLangCode: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "recipients"
        \.recipientId
        "consumer_disclosure"
        \.langCode
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.ConsumerDisclosure.Request.GetAccountIdEnvelopeIdRecipientIdLangCodeQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.ConsumerDisclosure {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.ConsumerDisclosure.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdEnvelopeIdRecipientIdQuery: Hashable, Sendable, Form.Coded {
        @Named("langCode")
        public var langCode: String?

        public init(langCode: String? = nil) {
            self.langCode = langCode
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.ConsumerDisclosure.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdEnvelopeIdRecipientIdLangCodeQuery: Hashable, Sendable, Form.Coded {
        @Named("langCode")
        public var langCode: String?

        public init(langCode: String? = nil) {
            self.langCode = langCode
        }
    }
}
