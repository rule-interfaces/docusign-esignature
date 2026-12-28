import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountRoleSettings: Hashable, Sendable, JSON.Coded {
        @Named("accountAgreementsAccessType")
        public var accountAgreementsAccessType: String?
        @Named("accountAgreementsAccessTypeMetadata")
        public var accountAgreementsAccessTypeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("accountManagementGranular")
        public var accountManagementGranular: Docusign.Esignature.AccountManagementGranular?
        @Named("allowAccountManagement")
        public var allowAccountManagement: String?
        @Named("allowAccountManagementMetadata")
        public var allowAccountManagementMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowApiAccess")
        public var allowApiAccess: String?
        @Named("allowApiAccessMetadata")
        public var allowApiAccessMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowApiAccessToAccount")
        public var allowApiAccessToAccount: String?
        @Named("allowApiAccessToAccountMetadata")
        public var allowApiAccessToAccountMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowApiSendingOnBehalfOfOthers")
        public var allowApiSendingOnBehalfOfOthers: String?
        @Named("allowApiSendingOnBehalfOfOthersMetadata")
        public var allowApiSendingOnBehalfOfOthersMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowApiSequentialSigning")
        public var allowApiSequentialSigning: String?
        @Named("allowApiSequentialSigningMetadata")
        public var allowApiSequentialSigningMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowAutoTagging")
        public var allowAutoTagging: String?
        @Named("allowAutoTaggingMetadata")
        public var allowAutoTaggingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowBulkSending")
        public var allowBulkSending: String?
        @Named("allowBulkSendingMetadata")
        public var allowBulkSendingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowDocuSignDesktopClient")
        public var allowDocuSignDesktopClient: String?
        @Named("allowDocuSignDesktopClientMetadata")
        public var allowDocuSignDesktopClientMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowedAddressBookAccess")
        public var allowedAddressBookAccess: String?
        @Named("allowedAddressBookAccessMetadata")
        public var allowedAddressBookAccessMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowedClickwrapsAccess")
        public var allowedClickwrapsAccess: String?
        @Named("allowedClickwrapsAccessMetadata")
        public var allowedClickwrapsAccessMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowedDocumentTemplateLibraryAccess")
        public var allowedDocumentTemplateLibraryAccess: String?
        @Named("allowedDocumentTemplateLibraryAccessMetadata")
        public var allowedDocumentTemplateLibraryAccessMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowedOrchestrationAccess")
        public var allowedOrchestrationAccess: String?
        @Named("allowedOrchestrationAccessMetadata")
        public var allowedOrchestrationAccessMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowedTemplateAccess")
        public var allowedTemplateAccess: String?
        @Named("allowedTemplateAccessMetadata")
        public var allowedTemplateAccessMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowedToBeEnvelopeTransferRecipient")
        public var allowedToBeEnvelopeTransferRecipient: String?
        @Named("allowedToBeEnvelopeTransferRecipientMetadata")
        public var allowedToBeEnvelopeTransferRecipientMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowEnvelopeSending")
        public var allowEnvelopeSending: String?
        @Named("allowEnvelopeSendingMetadata")
        public var allowEnvelopeSendingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowESealRecipients")
        public var allowESealRecipients: String?
        @Named("allowESealRecipientsMetadata")
        public var allowESealRecipientsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowPowerFormsAdminToAccessAllPowerFormEnvelopes")
        public var allowPowerFormsAdminToAccessAllPowerFormEnvelopes: String?
        @Named("allowPowerFormsAdminToAccessAllPowerFormEnvelopesMetadata")
        public var allowPowerFormsAdminToAccessAllPowerFormEnvelopesMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowSendersToSetRecipientEmailLanguage")
        public var allowSendersToSetRecipientEmailLanguage: String?
        @Named("allowSendersToSetRecipientEmailLanguageMetadata")
        public var allowSendersToSetRecipientEmailLanguageMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowSignerAttachments")
        public var allowSignerAttachments: String?
        @Named("allowSignerAttachmentsMetadata")
        public var allowSignerAttachmentsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowSupplementalDocuments")
        public var allowSupplementalDocuments: String?
        @Named("allowSupplementalDocumentsMetadata")
        public var allowSupplementalDocumentsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowTaggingInSendAndCorrect")
        public var allowTaggingInSendAndCorrect: String?
        @Named("allowTaggingInSendAndCorrectMetadata")
        public var allowTaggingInSendAndCorrectMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowTransactions")
        public var allowTransactions: String?
        @Named("allowTransactionsMetadata")
        public var allowTransactionsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowVaulting")
        public var allowVaulting: String?
        @Named("allowVaultingMetadata")
        public var allowVaultingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowWetSigningOverride")
        public var allowWetSigningOverride: String?
        @Named("allowWetSigningOverrideMetadata")
        public var allowWetSigningOverrideMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canBulkUploadAgreements")
        public var canBulkUploadAgreements: String?
        @Named("canBulkUploadAgreementsMetadata")
        public var canBulkUploadAgreementsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canCreateTransaction")
        public var canCreateTransaction: String?
        @Named("canCreateTransactionMetadata")
        public var canCreateTransactionMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canCreateWorkspaces")
        public var canCreateWorkspaces: String?
        @Named("canCreateWorkspacesMetadata")
        public var canCreateWorkspacesMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canDeleteDocumentsInTransaction")
        public var canDeleteDocumentsInTransaction: String?
        @Named("canDeleteDocumentsInTransactionMetadata")
        public var canDeleteDocumentsInTransactionMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canDeleteTransaction")
        public var canDeleteTransaction: String?
        @Named("canDeleteTransactionMetadata")
        public var canDeleteTransactionMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canManageAgreementDeskRequest")
        public var canManageAgreementDeskRequest: String?
        @Named("canManageAgreementDeskRequestMetadata")
        public var canManageAgreementDeskRequestMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canManageAgreementDeskRequestSetting")
        public var canManageAgreementDeskRequestSetting: String?
        @Named("canManageAgreementDeskRequestSettingMetadata")
        public var canManageAgreementDeskRequestSettingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canSendEnvelopesViaSMS")
        public var canSendEnvelopesViaSms: String?
        @Named("canSendEnvelopesViaSMSMetadata")
        public var canSendEnvelopesViaSmsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("disableDocumentUpload")
        public var disableDocumentUpload: String?
        @Named("disableDocumentUploadMetadata")
        public var disableDocumentUploadMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("disableOtherActions")
        public var disableOtherActions: String?
        @Named("disableOtherActionsMetadata")
        public var disableOtherActionsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableApiRequestLogging")
        public var enableApiRequestLogging: String?
        @Named("enableApiRequestLoggingMetadata")
        public var enableApiRequestLoggingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableKeyTermsSuggestionsByDocumentType")
        public var enableKeyTermsSuggestionsByDocumentType: String?
        @Named("enableKeyTermsSuggestionsByDocumentTypeMetadata")
        public var enableKeyTermsSuggestionsByDocumentTypeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableRecipientViewingNotifications")
        public var enableRecipientViewingNotifications: String?
        @Named("enableRecipientViewingNotificationsMetadata")
        public var enableRecipientViewingNotificationsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableSequentialSigningInterface")
        public var enableSequentialSigningInterface: String?
        @Named("enableSequentialSigningInterfaceMetadata")
        public var enableSequentialSigningInterfaceMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableTransactionPointIntegration")
        public var enableTransactionPointIntegration: String?
        @Named("enableTransactionPointIntegrationMetadata")
        public var enableTransactionPointIntegrationMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("playbookAccess")
        public var playbookAccess: String?
        @Named("playbookAccessMetadata")
        public var playbookAccessMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("powerFormRole")
        public var powerFormRole: String?
        @Named("powerFormRoleMetadata")
        public var powerFormRoleMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("receiveCompletedSelfSignedDocumentsAsEmailLinks")
        public var receiveCompletedSelfSignedDocumentsAsEmailLinks: String?
        @Named("receiveCompletedSelfSignedDocumentsAsEmailLinksMetadata")
        public var receiveCompletedSelfSignedDocumentsAsEmailLinksMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("signingUiVersionMetadata")
        public var signingUiVersionMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("supplementalDocumentsMustAccept")
        public var supplementalDocumentsMustAccept: String?
        @Named("supplementalDocumentsMustAcceptMetadata")
        public var supplementalDocumentsMustAcceptMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("supplementalDocumentsMustRead")
        public var supplementalDocumentsMustRead: String?
        @Named("supplementalDocumentsMustReadMetadata")
        public var supplementalDocumentsMustReadMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("supplementalDocumentsMustView")
        public var supplementalDocumentsMustView: String?
        @Named("supplementalDocumentsMustViewMetadata")
        public var supplementalDocumentsMustViewMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("useNewDocuSignExperienceInterface")
        public var useNewDocuSignExperienceInterface: String?
        @Named("useNewDocuSignExperienceInterfaceMetadata")
        public var useNewDocuSignExperienceInterfaceMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("useNewSendingInterface")
        public var useNewSendingInterface: String?
        @Named("useNewSendingInterfaceMetadata")
        public var useNewSendingInterfaceMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("vaultingMode")
        public var vaultingMode: String?
        @Named("vaultingModeMetadata")
        public var vaultingModeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("webForms")
        public var webForms: String?
        @Named("webFormsMetadata")
        public var webFormsMetadata: Docusign.Esignature.SettingsMetadata?

        @inline(never)
        public init(
            accountAgreementsAccessType: String? = nil,
            accountAgreementsAccessTypeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            accountManagementGranular: Docusign.Esignature.AccountManagementGranular? = nil,
            allowAccountManagement: String? = nil,
            allowAccountManagementMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowApiAccess: String? = nil,
            allowApiAccessMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowApiAccessToAccount: String? = nil,
            allowApiAccessToAccountMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowApiSendingOnBehalfOfOthers: String? = nil,
            allowApiSendingOnBehalfOfOthersMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowApiSequentialSigning: String? = nil,
            allowApiSequentialSigningMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowAutoTagging: String? = nil,
            allowAutoTaggingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowBulkSending: String? = nil,
            allowBulkSendingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowDocuSignDesktopClient: String? = nil,
            allowDocuSignDesktopClientMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowedAddressBookAccess: String? = nil,
            allowedAddressBookAccessMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowedClickwrapsAccess: String? = nil,
            allowedClickwrapsAccessMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowedDocumentTemplateLibraryAccess: String? = nil,
            allowedDocumentTemplateLibraryAccessMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowedOrchestrationAccess: String? = nil,
            allowedOrchestrationAccessMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowedTemplateAccess: String? = nil,
            allowedTemplateAccessMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowedToBeEnvelopeTransferRecipient: String? = nil,
            allowedToBeEnvelopeTransferRecipientMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowEnvelopeSending: String? = nil,
            allowEnvelopeSendingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowESealRecipients: String? = nil,
            allowESealRecipientsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowPowerFormsAdminToAccessAllPowerFormEnvelopes: String? = nil,
            allowPowerFormsAdminToAccessAllPowerFormEnvelopesMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowSendersToSetRecipientEmailLanguage: String? = nil,
            allowSendersToSetRecipientEmailLanguageMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowSignerAttachments: String? = nil,
            allowSignerAttachmentsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowSupplementalDocuments: String? = nil,
            allowSupplementalDocumentsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowTaggingInSendAndCorrect: String? = nil,
            allowTaggingInSendAndCorrectMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowTransactions: String? = nil,
            allowTransactionsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowVaulting: String? = nil,
            allowVaultingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowWetSigningOverride: String? = nil,
            allowWetSigningOverrideMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canBulkUploadAgreements: String? = nil,
            canBulkUploadAgreementsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canCreateTransaction: String? = nil,
            canCreateTransactionMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canCreateWorkspaces: String? = nil,
            canCreateWorkspacesMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canDeleteDocumentsInTransaction: String? = nil,
            canDeleteDocumentsInTransactionMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canDeleteTransaction: String? = nil,
            canDeleteTransactionMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canManageAgreementDeskRequest: String? = nil,
            canManageAgreementDeskRequestMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canManageAgreementDeskRequestSetting: String? = nil,
            canManageAgreementDeskRequestSettingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canSendEnvelopesViaSms: String? = nil,
            canSendEnvelopesViaSmsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            disableDocumentUpload: String? = nil,
            disableDocumentUploadMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            disableOtherActions: String? = nil,
            disableOtherActionsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableApiRequestLogging: String? = nil,
            enableApiRequestLoggingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableKeyTermsSuggestionsByDocumentType: String? = nil,
            enableKeyTermsSuggestionsByDocumentTypeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableRecipientViewingNotifications: String? = nil,
            enableRecipientViewingNotificationsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSequentialSigningInterface: String? = nil,
            enableSequentialSigningInterfaceMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableTransactionPointIntegration: String? = nil,
            enableTransactionPointIntegrationMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            playbookAccess: String? = nil,
            playbookAccessMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            powerFormRole: String? = nil,
            powerFormRoleMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            receiveCompletedSelfSignedDocumentsAsEmailLinks: String? = nil,
            receiveCompletedSelfSignedDocumentsAsEmailLinksMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            signingUiVersionMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            supplementalDocumentsMustAccept: String? = nil,
            supplementalDocumentsMustAcceptMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            supplementalDocumentsMustRead: String? = nil,
            supplementalDocumentsMustReadMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            supplementalDocumentsMustView: String? = nil,
            supplementalDocumentsMustViewMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            useNewDocuSignExperienceInterface: String? = nil,
            useNewDocuSignExperienceInterfaceMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            useNewSendingInterface: String? = nil,
            useNewSendingInterfaceMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            vaultingMode: String? = nil,
            vaultingModeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            webForms: String? = nil,
            webFormsMetadata: Docusign.Esignature.SettingsMetadata? = nil
        ) {
            self.accountAgreementsAccessType = accountAgreementsAccessType
            self.accountAgreementsAccessTypeMetadata = accountAgreementsAccessTypeMetadata
            self.accountManagementGranular = accountManagementGranular
            self.allowAccountManagement = allowAccountManagement
            self.allowAccountManagementMetadata = allowAccountManagementMetadata
            self.allowApiAccess = allowApiAccess
            self.allowApiAccessMetadata = allowApiAccessMetadata
            self.allowApiAccessToAccount = allowApiAccessToAccount
            self.allowApiAccessToAccountMetadata = allowApiAccessToAccountMetadata
            self.allowApiSendingOnBehalfOfOthers = allowApiSendingOnBehalfOfOthers
            self.allowApiSendingOnBehalfOfOthersMetadata = allowApiSendingOnBehalfOfOthersMetadata
            self.allowApiSequentialSigning = allowApiSequentialSigning
            self.allowApiSequentialSigningMetadata = allowApiSequentialSigningMetadata
            self.allowAutoTagging = allowAutoTagging
            self.allowAutoTaggingMetadata = allowAutoTaggingMetadata
            self.allowBulkSending = allowBulkSending
            self.allowBulkSendingMetadata = allowBulkSendingMetadata
            self.allowDocuSignDesktopClient = allowDocuSignDesktopClient
            self.allowDocuSignDesktopClientMetadata = allowDocuSignDesktopClientMetadata
            self.allowedAddressBookAccess = allowedAddressBookAccess
            self.allowedAddressBookAccessMetadata = allowedAddressBookAccessMetadata
            self.allowedClickwrapsAccess = allowedClickwrapsAccess
            self.allowedClickwrapsAccessMetadata = allowedClickwrapsAccessMetadata
            self.allowedDocumentTemplateLibraryAccess = allowedDocumentTemplateLibraryAccess
            self.allowedDocumentTemplateLibraryAccessMetadata = allowedDocumentTemplateLibraryAccessMetadata
            self.allowedOrchestrationAccess = allowedOrchestrationAccess
            self.allowedOrchestrationAccessMetadata = allowedOrchestrationAccessMetadata
            self.allowedTemplateAccess = allowedTemplateAccess
            self.allowedTemplateAccessMetadata = allowedTemplateAccessMetadata
            self.allowedToBeEnvelopeTransferRecipient = allowedToBeEnvelopeTransferRecipient
            self.allowedToBeEnvelopeTransferRecipientMetadata = allowedToBeEnvelopeTransferRecipientMetadata
            self.allowEnvelopeSending = allowEnvelopeSending
            self.allowEnvelopeSendingMetadata = allowEnvelopeSendingMetadata
            self.allowESealRecipients = allowESealRecipients
            self.allowESealRecipientsMetadata = allowESealRecipientsMetadata
            self.allowPowerFormsAdminToAccessAllPowerFormEnvelopes = allowPowerFormsAdminToAccessAllPowerFormEnvelopes
            self.allowPowerFormsAdminToAccessAllPowerFormEnvelopesMetadata = allowPowerFormsAdminToAccessAllPowerFormEnvelopesMetadata
            self.allowSendersToSetRecipientEmailLanguage = allowSendersToSetRecipientEmailLanguage
            self.allowSendersToSetRecipientEmailLanguageMetadata = allowSendersToSetRecipientEmailLanguageMetadata
            self.allowSignerAttachments = allowSignerAttachments
            self.allowSignerAttachmentsMetadata = allowSignerAttachmentsMetadata
            self.allowSupplementalDocuments = allowSupplementalDocuments
            self.allowSupplementalDocumentsMetadata = allowSupplementalDocumentsMetadata
            self.allowTaggingInSendAndCorrect = allowTaggingInSendAndCorrect
            self.allowTaggingInSendAndCorrectMetadata = allowTaggingInSendAndCorrectMetadata
            self.allowTransactions = allowTransactions
            self.allowTransactionsMetadata = allowTransactionsMetadata
            self.allowVaulting = allowVaulting
            self.allowVaultingMetadata = allowVaultingMetadata
            self.allowWetSigningOverride = allowWetSigningOverride
            self.allowWetSigningOverrideMetadata = allowWetSigningOverrideMetadata
            self.canBulkUploadAgreements = canBulkUploadAgreements
            self.canBulkUploadAgreementsMetadata = canBulkUploadAgreementsMetadata
            self.canCreateTransaction = canCreateTransaction
            self.canCreateTransactionMetadata = canCreateTransactionMetadata
            self.canCreateWorkspaces = canCreateWorkspaces
            self.canCreateWorkspacesMetadata = canCreateWorkspacesMetadata
            self.canDeleteDocumentsInTransaction = canDeleteDocumentsInTransaction
            self.canDeleteDocumentsInTransactionMetadata = canDeleteDocumentsInTransactionMetadata
            self.canDeleteTransaction = canDeleteTransaction
            self.canDeleteTransactionMetadata = canDeleteTransactionMetadata
            self.canManageAgreementDeskRequest = canManageAgreementDeskRequest
            self.canManageAgreementDeskRequestMetadata = canManageAgreementDeskRequestMetadata
            self.canManageAgreementDeskRequestSetting = canManageAgreementDeskRequestSetting
            self.canManageAgreementDeskRequestSettingMetadata = canManageAgreementDeskRequestSettingMetadata
            self.canSendEnvelopesViaSms = canSendEnvelopesViaSms
            self.canSendEnvelopesViaSmsMetadata = canSendEnvelopesViaSmsMetadata
            self.disableDocumentUpload = disableDocumentUpload
            self.disableDocumentUploadMetadata = disableDocumentUploadMetadata
            self.disableOtherActions = disableOtherActions
            self.disableOtherActionsMetadata = disableOtherActionsMetadata
            self.enableApiRequestLogging = enableApiRequestLogging
            self.enableApiRequestLoggingMetadata = enableApiRequestLoggingMetadata
            self.enableKeyTermsSuggestionsByDocumentType = enableKeyTermsSuggestionsByDocumentType
            self.enableKeyTermsSuggestionsByDocumentTypeMetadata = enableKeyTermsSuggestionsByDocumentTypeMetadata
            self.enableRecipientViewingNotifications = enableRecipientViewingNotifications
            self.enableRecipientViewingNotificationsMetadata = enableRecipientViewingNotificationsMetadata
            self.enableSequentialSigningInterface = enableSequentialSigningInterface
            self.enableSequentialSigningInterfaceMetadata = enableSequentialSigningInterfaceMetadata
            self.enableTransactionPointIntegration = enableTransactionPointIntegration
            self.enableTransactionPointIntegrationMetadata = enableTransactionPointIntegrationMetadata
            self.playbookAccess = playbookAccess
            self.playbookAccessMetadata = playbookAccessMetadata
            self.powerFormRole = powerFormRole
            self.powerFormRoleMetadata = powerFormRoleMetadata
            self.receiveCompletedSelfSignedDocumentsAsEmailLinks = receiveCompletedSelfSignedDocumentsAsEmailLinks
            self.receiveCompletedSelfSignedDocumentsAsEmailLinksMetadata = receiveCompletedSelfSignedDocumentsAsEmailLinksMetadata
            self.signingUiVersionMetadata = signingUiVersionMetadata
            self.supplementalDocumentsMustAccept = supplementalDocumentsMustAccept
            self.supplementalDocumentsMustAcceptMetadata = supplementalDocumentsMustAcceptMetadata
            self.supplementalDocumentsMustRead = supplementalDocumentsMustRead
            self.supplementalDocumentsMustReadMetadata = supplementalDocumentsMustReadMetadata
            self.supplementalDocumentsMustView = supplementalDocumentsMustView
            self.supplementalDocumentsMustViewMetadata = supplementalDocumentsMustViewMetadata
            self.useNewDocuSignExperienceInterface = useNewDocuSignExperienceInterface
            self.useNewDocuSignExperienceInterfaceMetadata = useNewDocuSignExperienceInterfaceMetadata
            self.useNewSendingInterface = useNewSendingInterface
            self.useNewSendingInterfaceMetadata = useNewSendingInterfaceMetadata
            self.vaultingMode = vaultingMode
            self.vaultingModeMetadata = vaultingModeMetadata
            self.webForms = webForms
            self.webFormsMetadata = webFormsMetadata
        }
    }
}
