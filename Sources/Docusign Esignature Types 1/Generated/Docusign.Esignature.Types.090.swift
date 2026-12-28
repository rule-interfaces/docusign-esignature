import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountUISettings: Hashable, Sendable, JSON.Coded {
        @Named("adminMessage")
        public var adminMessage: Docusign.Esignature.AdminMessage?
        @Named("allowUsersToEditSharedAccess")
        public var allowUsersToEditSharedAccess: String?
        @Named("allowUsersToEditSharedAccessMetadata")
        public var allowUsersToEditSharedAccessMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("askAnAdmin")
        public var askAnAdmin: Docusign.Esignature.AskAnAdmin?
        @Named("clickwrapSchemaVersion")
        public var clickwrapSchemaVersion: String?
        @Named("clickwrapSchemaVersionMetadata")
        public var clickwrapSchemaVersionMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("disableWebAppAccess")
        public var disableWebAppAccess: String?
        @Named("disableWebAppAccessMetadata")
        public var disableWebAppAccessMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableAdminMessage")
        public var enableAdminMessage: String?
        @Named("enableAdminMessageMetadata")
        public var enableAdminMessageMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableEasySignCanUseMultiTemplateApply")
        public var enableEasySignCanUseMultiTemplateApply: String?
        @Named("enableEasySignCanUseMultiTemplateApplyMetadata")
        public var enableEasySignCanUseMultiTemplateApplyMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableEasySignTemplateUpload")
        public var enableEasySignTemplateUpload: String?
        @Named("enableEasySignTemplateUploadMetadata")
        public var enableEasySignTemplateUploadMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableEnvelopeCopyWithData")
        public var enableEnvelopeCopyWithData: String?
        @Named("enableEnvelopeCopyWithDataMetadata")
        public var enableEnvelopeCopyWithDataMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableEnvelopeTypes")
        public var enableEnvelopeTypes: String?
        @Named("enableEnvelopeTypesMetadata")
        public var enableEnvelopeTypesMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableLegacySendflowLink")
        public var enableLegacySendflowLink: String?
        @Named("enableLegacySendflowLinkMetadata")
        public var enableLegacySendflowLinkMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("hasExternalLinkedAccounts")
        public var hasExternalLinkedAccounts: String?
        @Named("hasExternalLinkedAccountsMetadata")
        public var hasExternalLinkedAccountsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("hideSendAnEnvelope")
        public var hideSendAnEnvelope: String?
        @Named("hideSendAnEnvelopeMetadata")
        public var hideSendAnEnvelopeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("hideUseATemplate")
        public var hideUseATemplate: String?
        @Named("hideUseATemplateInPrepare")
        public var hideUseATemplateInPrepare: String?
        @Named("hideUseATemplateInPrepareMetadata")
        public var hideUseATemplateInPrepareMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("hideUseATemplateMetadata")
        public var hideUseATemplateMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("orderBasedRecipientIdGeneration")
        public var orderBasedRecipientIdGeneration: String?
        @Named("orderBasedRecipientIdGenerationMetadata")
        public var orderBasedRecipientIdGenerationMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("removeEnvelopeForwarding")
        public var removeEnvelopeForwarding: String?
        @Named("removeEnvelopeForwardingMetadata")
        public var removeEnvelopeForwardingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("shouldRedactAccessCode")
        public var shouldRedactAccessCode: String?
        @Named("shouldRedactAccessCodeMetadata")
        public var shouldRedactAccessCodeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("uploadNewImageToSignOrInitial")
        public var uploadNewImageToSignOrInitial: String?
        @Named("uploadNewImageToSignOrInitialMetadata")
        public var uploadNewImageToSignOrInitialMetadata: Docusign.Esignature.SettingsMetadata?

        @inline(never)
        public init(
            adminMessage: Docusign.Esignature.AdminMessage? = nil,
            allowUsersToEditSharedAccess: String? = nil,
            allowUsersToEditSharedAccessMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            askAnAdmin: Docusign.Esignature.AskAnAdmin? = nil,
            clickwrapSchemaVersion: String? = nil,
            clickwrapSchemaVersionMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            disableWebAppAccess: String? = nil,
            disableWebAppAccessMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableAdminMessage: String? = nil,
            enableAdminMessageMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableEasySignCanUseMultiTemplateApply: String? = nil,
            enableEasySignCanUseMultiTemplateApplyMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableEasySignTemplateUpload: String? = nil,
            enableEasySignTemplateUploadMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableEnvelopeCopyWithData: String? = nil,
            enableEnvelopeCopyWithDataMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableEnvelopeTypes: String? = nil,
            enableEnvelopeTypesMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableLegacySendflowLink: String? = nil,
            enableLegacySendflowLinkMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            hasExternalLinkedAccounts: String? = nil,
            hasExternalLinkedAccountsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            hideSendAnEnvelope: String? = nil,
            hideSendAnEnvelopeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            hideUseATemplate: String? = nil,
            hideUseATemplateInPrepare: String? = nil,
            hideUseATemplateInPrepareMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            hideUseATemplateMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            orderBasedRecipientIdGeneration: String? = nil,
            orderBasedRecipientIdGenerationMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            removeEnvelopeForwarding: String? = nil,
            removeEnvelopeForwardingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            shouldRedactAccessCode: String? = nil,
            shouldRedactAccessCodeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            uploadNewImageToSignOrInitial: String? = nil,
            uploadNewImageToSignOrInitialMetadata: Docusign.Esignature.SettingsMetadata? = nil
        ) {
            self.adminMessage = adminMessage
            self.allowUsersToEditSharedAccess = allowUsersToEditSharedAccess
            self.allowUsersToEditSharedAccessMetadata = allowUsersToEditSharedAccessMetadata
            self.askAnAdmin = askAnAdmin
            self.clickwrapSchemaVersion = clickwrapSchemaVersion
            self.clickwrapSchemaVersionMetadata = clickwrapSchemaVersionMetadata
            self.disableWebAppAccess = disableWebAppAccess
            self.disableWebAppAccessMetadata = disableWebAppAccessMetadata
            self.enableAdminMessage = enableAdminMessage
            self.enableAdminMessageMetadata = enableAdminMessageMetadata
            self.enableEasySignCanUseMultiTemplateApply = enableEasySignCanUseMultiTemplateApply
            self.enableEasySignCanUseMultiTemplateApplyMetadata = enableEasySignCanUseMultiTemplateApplyMetadata
            self.enableEasySignTemplateUpload = enableEasySignTemplateUpload
            self.enableEasySignTemplateUploadMetadata = enableEasySignTemplateUploadMetadata
            self.enableEnvelopeCopyWithData = enableEnvelopeCopyWithData
            self.enableEnvelopeCopyWithDataMetadata = enableEnvelopeCopyWithDataMetadata
            self.enableEnvelopeTypes = enableEnvelopeTypes
            self.enableEnvelopeTypesMetadata = enableEnvelopeTypesMetadata
            self.enableLegacySendflowLink = enableLegacySendflowLink
            self.enableLegacySendflowLinkMetadata = enableLegacySendflowLinkMetadata
            self.hasExternalLinkedAccounts = hasExternalLinkedAccounts
            self.hasExternalLinkedAccountsMetadata = hasExternalLinkedAccountsMetadata
            self.hideSendAnEnvelope = hideSendAnEnvelope
            self.hideSendAnEnvelopeMetadata = hideSendAnEnvelopeMetadata
            self.hideUseATemplate = hideUseATemplate
            self.hideUseATemplateInPrepare = hideUseATemplateInPrepare
            self.hideUseATemplateInPrepareMetadata = hideUseATemplateInPrepareMetadata
            self.hideUseATemplateMetadata = hideUseATemplateMetadata
            self.orderBasedRecipientIdGeneration = orderBasedRecipientIdGeneration
            self.orderBasedRecipientIdGenerationMetadata = orderBasedRecipientIdGenerationMetadata
            self.removeEnvelopeForwarding = removeEnvelopeForwarding
            self.removeEnvelopeForwardingMetadata = removeEnvelopeForwardingMetadata
            self.shouldRedactAccessCode = shouldRedactAccessCode
            self.shouldRedactAccessCodeMetadata = shouldRedactAccessCodeMetadata
            self.uploadNewImageToSignOrInitial = uploadNewImageToSignOrInitial
            self.uploadNewImageToSignOrInitialMetadata = uploadNewImageToSignOrInitialMetadata
        }
    }
}
