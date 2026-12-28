import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SenderEmailNotifications: Hashable, Sendable, JSON.Coded {
        @Named("changedSigner")
        public var changedSigner: String?
        @Named("clickwrapResponsesLimitNotificationEmail")
        public var clickwrapResponsesLimitNotificationEmail: String?
        @Named("commentsOnlyPrivateAndMention")
        public var commentsOnlyPrivateAndMention: String?
        @Named("commentsReceiveAll")
        public var commentsReceiveAll: String?
        @Named("deliveryFailed")
        public var deliveryFailed: String?
        @Named("envelopeComplete")
        public var envelopeComplete: String?
        @Named("offlineSigningFailed")
        public var offlineSigningFailed: String?
        @Named("powerformResponsesLimitNotificationEmail")
        public var powerformResponsesLimitNotificationEmail: String?
        @Named("purgeDocuments")
        public var purgeDocuments: String?
        @Named("recipientViewed")
        public var recipientViewed: String?
        @Named("senderEnvelopeDeclined")
        public var senderEnvelopeDeclined: String?
        @Named("withdrawnConsent")
        public var withdrawnConsent: String?

        public init(
            changedSigner: String? = nil,
            clickwrapResponsesLimitNotificationEmail: String? = nil,
            commentsOnlyPrivateAndMention: String? = nil,
            commentsReceiveAll: String? = nil,
            deliveryFailed: String? = nil,
            envelopeComplete: String? = nil,
            offlineSigningFailed: String? = nil,
            powerformResponsesLimitNotificationEmail: String? = nil,
            purgeDocuments: String? = nil,
            recipientViewed: String? = nil,
            senderEnvelopeDeclined: String? = nil,
            withdrawnConsent: String? = nil
        ) {
            self.changedSigner = changedSigner
            self.clickwrapResponsesLimitNotificationEmail = clickwrapResponsesLimitNotificationEmail
            self.commentsOnlyPrivateAndMention = commentsOnlyPrivateAndMention
            self.commentsReceiveAll = commentsReceiveAll
            self.deliveryFailed = deliveryFailed
            self.envelopeComplete = envelopeComplete
            self.offlineSigningFailed = offlineSigningFailed
            self.powerformResponsesLimitNotificationEmail = powerformResponsesLimitNotificationEmail
            self.purgeDocuments = purgeDocuments
            self.recipientViewed = recipientViewed
            self.senderEnvelopeDeclined = senderEnvelopeDeclined
            self.withdrawnConsent = withdrawnConsent
        }
    }
}
