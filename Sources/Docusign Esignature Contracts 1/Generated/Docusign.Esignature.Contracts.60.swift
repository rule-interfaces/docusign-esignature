import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts1.Accounts.Envelopes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recipients: Recipients.Interface, Sendable {
        public protocol Interface {
            var consumerDisclosure: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.ConsumerDisclosure { get }
            var documentVisibility: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DocumentVisibility { get }
            var initialsImage: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.InitialsImage { get }
            var signature: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Signature { get }
            var signatureImage: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.SignatureImage { get }
            var tabs: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs { get }
            var views: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Views { get }
            func get(
                accountId: String,
                envelopeId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request.GetQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeRecipients
            func create(
                accountId: String,
                envelopeId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request.CreateQuery,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeRecipients
            func update(
                accountId: String,
                envelopeId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request.UpdateQuery,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.RecipientsUpdateSummary
            func delete(
                accountId: String,
                envelopeId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request.DeleteAccountIdEnvelopeIdRequest
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeRecipients
            func delete(accountId: String, envelopeId: String, recipientId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeRecipients
            func identityProofToken(
                accountId: String,
                envelopeId: String,
                recipientId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request.IdentityProofTokenQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.IdEvidenceResourceToken
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "recipients"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request.GetQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "recipients"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request.CreateQuery.self)
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request.Create.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("restapi/v2.1/accounts/{}/envelopes/transfer_rules/{}")
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "recipients"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request.UpdateQuery.self)
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request.Update.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DeleteAccountIdEnvelopeIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("restapi/v2.1/accounts/{}/envelopes/transfer_rules/{}")
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "recipients"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request.DeleteAccountIdEnvelopeIdRequest.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DeleteAccountIdEnvelopeIdRecipientId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "recipients"
        \.recipientId
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.IdentityProofToken: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "recipients"
        \.recipientId
        "identity_proof_token"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request.IdentityProofTokenQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeAnchorTabLocations: String?
        public var includeExtended: String?
        public var includeMetadata: String?
        public var includeTabs: String?

        public init(includeAnchorTabLocations: String? = nil, includeExtended: String? = nil, includeMetadata: String? = nil, includeTabs: String? = nil) {
            self.includeAnchorTabLocations = includeAnchorTabLocations
            self.includeExtended = includeExtended
            self.includeMetadata = includeMetadata
            self.includeTabs = includeTabs
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var resendEnvelope: String?

        public init(resendEnvelope: String? = nil) {
            self.resendEnvelope = resendEnvelope
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var agents: [Docusign.Esignature.Agent]?
        @Named("authorizedSignatories")
        public var authorizedSignatories: [Docusign.Esignature.AuthorizedSignatory]?
        @Named("carbonCopies")
        public var carbonCopies: [Docusign.Esignature.CarbonCopy]?
        @Named("certifiedDeliveries")
        public var certifiedDeliveries: [Docusign.Esignature.CertifiedDelivery]?
        @Named("currentRoutingOrder")
        public var currentRoutingOrder: String?
        public var editors: [Docusign.Esignature.Editor]?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("inPersonSigners")
        public var inPersonSigners: [Docusign.Esignature.InPersonSigner]?
        public var intermediaries: [Docusign.Esignature.Intermediary]?
        public var notaries: [Docusign.Esignature.NotaryRecipient]?
        @Named("notaryWitnesses")
        public var notaryWitnesses: [Docusign.Esignature.NotaryWitness]?
        public var participants: [Docusign.Esignature.Participant]?
        @Named("recipientCount")
        public var recipientCount: String?
        public var seals: [Docusign.Esignature.SealSign]?
        public var signers: [Docusign.Esignature.Signer]?
        public var witnesses: [Docusign.Esignature.Witness]?

        public init(
            agents: [Docusign.Esignature.Agent]? = nil,
            authorizedSignatories: [Docusign.Esignature.AuthorizedSignatory]? = nil,
            carbonCopies: [Docusign.Esignature.CarbonCopy]? = nil,
            certifiedDeliveries: [Docusign.Esignature.CertifiedDelivery]? = nil,
            currentRoutingOrder: String? = nil,
            editors: [Docusign.Esignature.Editor]? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            inPersonSigners: [Docusign.Esignature.InPersonSigner]? = nil,
            intermediaries: [Docusign.Esignature.Intermediary]? = nil,
            notaries: [Docusign.Esignature.NotaryRecipient]? = nil,
            notaryWitnesses: [Docusign.Esignature.NotaryWitness]? = nil,
            participants: [Docusign.Esignature.Participant]? = nil,
            recipientCount: String? = nil,
            seals: [Docusign.Esignature.SealSign]? = nil,
            signers: [Docusign.Esignature.Signer]? = nil,
            witnesses: [Docusign.Esignature.Witness]? = nil
        ) {
            self.agents = agents
            self.authorizedSignatories = authorizedSignatories
            self.carbonCopies = carbonCopies
            self.certifiedDeliveries = certifiedDeliveries
            self.currentRoutingOrder = currentRoutingOrder
            self.editors = editors
            self.errorDetails = errorDetails
            self.inPersonSigners = inPersonSigners
            self.intermediaries = intermediaries
            self.notaries = notaries
            self.notaryWitnesses = notaryWitnesses
            self.participants = participants
            self.recipientCount = recipientCount
            self.seals = seals
            self.signers = signers
            self.witnesses = witnesses
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var combineSameOrderRecipients: String?
        public var offlineSigning: String?
        public var resendEnvelope: String?

        public init(combineSameOrderRecipients: String? = nil, offlineSigning: String? = nil, resendEnvelope: String? = nil) {
            self.combineSameOrderRecipients = combineSameOrderRecipients
            self.offlineSigning = offlineSigning
            self.resendEnvelope = resendEnvelope
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var agents: [Docusign.Esignature.Agent]?
        @Named("authorizedSignatories")
        public var authorizedSignatories: [Docusign.Esignature.AuthorizedSignatory]?
        @Named("carbonCopies")
        public var carbonCopies: [Docusign.Esignature.CarbonCopy]?
        @Named("certifiedDeliveries")
        public var certifiedDeliveries: [Docusign.Esignature.CertifiedDelivery]?
        @Named("currentRoutingOrder")
        public var currentRoutingOrder: String?
        public var editors: [Docusign.Esignature.Editor]?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("inPersonSigners")
        public var inPersonSigners: [Docusign.Esignature.InPersonSigner]?
        public var intermediaries: [Docusign.Esignature.Intermediary]?
        public var notaries: [Docusign.Esignature.NotaryRecipient]?
        @Named("notaryWitnesses")
        public var notaryWitnesses: [Docusign.Esignature.NotaryWitness]?
        public var participants: [Docusign.Esignature.Participant]?
        @Named("recipientCount")
        public var recipientCount: String?
        public var seals: [Docusign.Esignature.SealSign]?
        public var signers: [Docusign.Esignature.Signer]?
        public var witnesses: [Docusign.Esignature.Witness]?

        public init(
            agents: [Docusign.Esignature.Agent]? = nil,
            authorizedSignatories: [Docusign.Esignature.AuthorizedSignatory]? = nil,
            carbonCopies: [Docusign.Esignature.CarbonCopy]? = nil,
            certifiedDeliveries: [Docusign.Esignature.CertifiedDelivery]? = nil,
            currentRoutingOrder: String? = nil,
            editors: [Docusign.Esignature.Editor]? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            inPersonSigners: [Docusign.Esignature.InPersonSigner]? = nil,
            intermediaries: [Docusign.Esignature.Intermediary]? = nil,
            notaries: [Docusign.Esignature.NotaryRecipient]? = nil,
            notaryWitnesses: [Docusign.Esignature.NotaryWitness]? = nil,
            participants: [Docusign.Esignature.Participant]? = nil,
            recipientCount: String? = nil,
            seals: [Docusign.Esignature.SealSign]? = nil,
            signers: [Docusign.Esignature.Signer]? = nil,
            witnesses: [Docusign.Esignature.Witness]? = nil
        ) {
            self.agents = agents
            self.authorizedSignatories = authorizedSignatories
            self.carbonCopies = carbonCopies
            self.certifiedDeliveries = certifiedDeliveries
            self.currentRoutingOrder = currentRoutingOrder
            self.editors = editors
            self.errorDetails = errorDetails
            self.inPersonSigners = inPersonSigners
            self.intermediaries = intermediaries
            self.notaries = notaries
            self.notaryWitnesses = notaryWitnesses
            self.participants = participants
            self.recipientCount = recipientCount
            self.seals = seals
            self.signers = signers
            self.witnesses = witnesses
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccountIdEnvelopeIdRequest: Hashable, Sendable, JSON.Coded {
        public var agents: [Docusign.Esignature.Agent]?
        @Named("authorizedSignatories")
        public var authorizedSignatories: [Docusign.Esignature.AuthorizedSignatory]?
        @Named("carbonCopies")
        public var carbonCopies: [Docusign.Esignature.CarbonCopy]?
        @Named("certifiedDeliveries")
        public var certifiedDeliveries: [Docusign.Esignature.CertifiedDelivery]?
        @Named("currentRoutingOrder")
        public var currentRoutingOrder: String?
        public var editors: [Docusign.Esignature.Editor]?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("inPersonSigners")
        public var inPersonSigners: [Docusign.Esignature.InPersonSigner]?
        public var intermediaries: [Docusign.Esignature.Intermediary]?
        public var notaries: [Docusign.Esignature.NotaryRecipient]?
        @Named("notaryWitnesses")
        public var notaryWitnesses: [Docusign.Esignature.NotaryWitness]?
        public var participants: [Docusign.Esignature.Participant]?
        @Named("recipientCount")
        public var recipientCount: String?
        public var seals: [Docusign.Esignature.SealSign]?
        public var signers: [Docusign.Esignature.Signer]?
        public var witnesses: [Docusign.Esignature.Witness]?

        public init(
            agents: [Docusign.Esignature.Agent]? = nil,
            authorizedSignatories: [Docusign.Esignature.AuthorizedSignatory]? = nil,
            carbonCopies: [Docusign.Esignature.CarbonCopy]? = nil,
            certifiedDeliveries: [Docusign.Esignature.CertifiedDelivery]? = nil,
            currentRoutingOrder: String? = nil,
            editors: [Docusign.Esignature.Editor]? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            inPersonSigners: [Docusign.Esignature.InPersonSigner]? = nil,
            intermediaries: [Docusign.Esignature.Intermediary]? = nil,
            notaries: [Docusign.Esignature.NotaryRecipient]? = nil,
            notaryWitnesses: [Docusign.Esignature.NotaryWitness]? = nil,
            participants: [Docusign.Esignature.Participant]? = nil,
            recipientCount: String? = nil,
            seals: [Docusign.Esignature.SealSign]? = nil,
            signers: [Docusign.Esignature.Signer]? = nil,
            witnesses: [Docusign.Esignature.Witness]? = nil
        ) {
            self.agents = agents
            self.authorizedSignatories = authorizedSignatories
            self.carbonCopies = carbonCopies
            self.certifiedDeliveries = certifiedDeliveries
            self.currentRoutingOrder = currentRoutingOrder
            self.editors = editors
            self.errorDetails = errorDetails
            self.inPersonSigners = inPersonSigners
            self.intermediaries = intermediaries
            self.notaries = notaries
            self.notaryWitnesses = notaryWitnesses
            self.participants = participants
            self.recipientCount = recipientCount
            self.seals = seals
            self.signers = signers
            self.witnesses = witnesses
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct IdentityProofTokenQuery: Hashable, Sendable, Form.Coded {
        public var tokenScopes: String?

        public init(tokenScopes: String? = nil) {
            self.tokenScopes = tokenScopes
        }
    }
}
