import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignerEmailNotifications: Hashable, Sendable, JSON.Coded {
        @Named("agentNotification")
        public var agentNotification: String?
        @Named("carbonCopyNotification")
        public var carbonCopyNotification: String?
        @Named("certifiedDeliveryNotification")
        public var certifiedDeliveryNotification: String?
        @Named("commentsOnlyPrivateAndMention")
        public var commentsOnlyPrivateAndMention: String?
        @Named("commentsReceiveAll")
        public var commentsReceiveAll: String?
        @Named("documentMarkupActivation")
        public var documentMarkupActivation: String?
        @Named("envelopeActivation")
        public var envelopeActivation: String?
        @Named("envelopeComplete")
        public var envelopeComplete: String?
        @Named("envelopeCorrected")
        public var envelopeCorrected: String?
        @Named("envelopeDeclined")
        public var envelopeDeclined: String?
        @Named("envelopeVoided")
        public var envelopeVoided: String?
        @Named("faxReceived")
        public var faxReceived: String?
        @Named("offlineSigningFailed")
        public var offlineSigningFailed: String?
        @Named("purgeDocuments")
        public var purgeDocuments: String?
        @Named("reassignedSigner")
        public var reassignedSigner: String?
        @Named("whenSigningGroupMember")
        public var whenSigningGroupMember: String?

        public init(
            agentNotification: String? = nil,
            carbonCopyNotification: String? = nil,
            certifiedDeliveryNotification: String? = nil,
            commentsOnlyPrivateAndMention: String? = nil,
            commentsReceiveAll: String? = nil,
            documentMarkupActivation: String? = nil,
            envelopeActivation: String? = nil,
            envelopeComplete: String? = nil,
            envelopeCorrected: String? = nil,
            envelopeDeclined: String? = nil,
            envelopeVoided: String? = nil,
            faxReceived: String? = nil,
            offlineSigningFailed: String? = nil,
            purgeDocuments: String? = nil,
            reassignedSigner: String? = nil,
            whenSigningGroupMember: String? = nil
        ) {
            self.agentNotification = agentNotification
            self.carbonCopyNotification = carbonCopyNotification
            self.certifiedDeliveryNotification = certifiedDeliveryNotification
            self.commentsOnlyPrivateAndMention = commentsOnlyPrivateAndMention
            self.commentsReceiveAll = commentsReceiveAll
            self.documentMarkupActivation = documentMarkupActivation
            self.envelopeActivation = envelopeActivation
            self.envelopeComplete = envelopeComplete
            self.envelopeCorrected = envelopeCorrected
            self.envelopeDeclined = envelopeDeclined
            self.envelopeVoided = envelopeVoided
            self.faxReceived = faxReceived
            self.offlineSigningFailed = offlineSigningFailed
            self.purgeDocuments = purgeDocuments
            self.reassignedSigner = reassignedSigner
            self.whenSigningGroupMember = whenSigningGroupMember
        }
    }
}
