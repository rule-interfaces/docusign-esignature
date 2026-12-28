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

extension DocusignEsignatureContracts2.Accounts.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recipients: Recipients.Interface, Sendable {
        public protocol Interface {
            var documentVisibility: DocusignEsignatureContracts2.Accounts.Templates.Recipients.DocumentVisibility { get }
            var tabs: DocusignEsignatureContracts2.Accounts.Templates.Recipients.Tabs { get }
            func get(
                accountId: String,
                templateId: String,
                _ query: DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request.GetQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Recipients
            func create(
                accountId: String,
                templateId: String,
                _ query: DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request.CreateQuery,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Recipients
            func update(
                accountId: String,
                templateId: String,
                _ query: DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request.UpdateQuery,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.RecipientsUpdateSummary
            func delete(
                accountId: String,
                templateId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request.DeleteAccountIdTemplateIdRequest
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Recipients
            func delete(
                accountId: String,
                templateId: String,
                recipientId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request.DeleteAccountIdTemplateIdRecipientId
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Recipients
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Recipients: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Templates.Recipients.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "recipients"
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request.GetQuery.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Recipients.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "recipients"
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request.CreateQuery.self)
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request.Create.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Recipients.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "recipients"
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request.UpdateQuery.self)
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request.Update.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Recipients.DeleteAccountIdTemplateIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "recipients"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request.DeleteAccountIdTemplateIdRequest.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Recipients.DeleteAccountIdTemplateIdRecipientId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "recipients"
        \.recipientId
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request.DeleteAccountIdTemplateIdRecipientId.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Recipients {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeAnchorTabLocations: String?
        public var includeExtended: String?
        public var includeTabs: String?

        public init(includeAnchorTabLocations: String? = nil, includeExtended: String? = nil, includeTabs: String? = nil) {
            self.includeAnchorTabLocations = includeAnchorTabLocations
            self.includeExtended = includeExtended
            self.includeTabs = includeTabs
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var resendEnvelope: String?

        public init(resendEnvelope: String? = nil) {
            self.resendEnvelope = resendEnvelope
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request {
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

extension DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var resendEnvelope: String?

        public init(resendEnvelope: String? = nil) {
            self.resendEnvelope = resendEnvelope
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request {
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

extension DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccountIdTemplateIdRequest: Hashable, Sendable, JSON.Coded {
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

extension DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccountIdTemplateIdRecipientId: Hashable, Sendable, JSON.Coded {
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
