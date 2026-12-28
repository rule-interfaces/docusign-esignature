import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopeRecipients: Hashable, Sendable, JSON.Coded {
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
