import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts2.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var bccEmailArchives: DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives { get }
            var enoteConfiguration: DocusignEsignatureContracts2.Accounts.Settings.EnoteConfiguration { get }
            var envelopePurgeConfiguration: DocusignEsignatureContracts2.Accounts.Settings.EnvelopePurgeConfiguration { get }
            var notificationDefaults: DocusignEsignatureContracts2.Accounts.Settings.NotificationDefaults { get }
            var passwordRules: DocusignEsignatureContracts2.Accounts.Settings.PasswordRules { get }
            var tabs: DocusignEsignatureContracts2.Accounts.Settings.Tabs { get }
            func get(accountId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountSettingsInformation
            func update(accountId: String, _ request: DocusignEsignatureContracts2.Accounts.Settings.Request.Update) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "settings"
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "settings"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Settings.Request.Update.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("accessCodeFormat")
        public var accessCodeFormat: Docusign.Esignature.AccessCodeFormat?
        @Named("accountDateTimeFormat")
        public var accountDateTimeFormat: String?
        @Named("accountDateTimeFormatMetadata")
        public var accountDateTimeFormatMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("accountDefaultLanguage")
        public var accountDefaultLanguage: String?
        @Named("accountDefaultLanguageMetadata")
        public var accountDefaultLanguageMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("accountName")
        public var accountName: String?
        @Named("accountNameMetadata")
        public var accountNameMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("accountNotification")
        public var accountNotification: Docusign.Esignature.AccountNotification?
        @Named("accountUISettings")
        public var accountUiSettings: Docusign.Esignature.AccountUISettings?
        @Named("additionalSettings")
        public var additionalSettings: [Docusign.Esignature.AdditionalSetting]?
        @Named("adoptSigConfig")
        public var adoptSigConfig: String?
        @Named("adoptSigConfigMetadata")
        public var adoptSigConfigMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("advancedCorrect")
        public var advancedCorrect: String?
        @Named("advancedCorrectMetadata")
        public var advancedCorrectMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("advancedSearchEnableTabField")
        public var advancedSearchEnableTabField: String?
        @Named("advancedSearchEnableTabFieldMetadata")
        public var advancedSearchEnableTabFieldMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("advancedSearchEnableTemplateIdField")
        public var advancedSearchEnableTemplateIdField: String?
        @Named("advancedSearchEnableTemplateIdFieldMetadata")
        public var advancedSearchEnableTemplateIdFieldMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("advancedSearchEnableTemplateNameField")
        public var advancedSearchEnableTemplateNameField: String?
        @Named("advancedSearchEnableTemplateNameFieldMetadata")
        public var advancedSearchEnableTemplateNameFieldMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("aiAssistedWebFormCreationLevel")
        public var aiAssistedWebFormCreationLevel: String?
        @Named("aiAssistedWebFormCreationLevelMetadata")
        public var aiAssistedWebFormCreationLevelMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowAccessCodeFormat")
        public var allowAccessCodeFormat: String?
        @Named("allowAccessCodeFormatMetadata")
        public var allowAccessCodeFormatMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowAccountManagementGranular")
        public var allowAccountManagementGranular: String?
        @Named("allowAccountManagementGranularMetadata")
        public var allowAccountManagementGranularMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowAccountMemberNameChange")
        public var allowAccountMemberNameChange: String?
        @Named("allowAccountMemberNameChangeMetadata")
        public var allowAccountMemberNameChangeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowACE")
        public var allowAce: String?
        @Named("allowACEMetadata")
        public var allowAceMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowAdvancedRecipientRoutingConditional")
        public var allowAdvancedRecipientRoutingConditional: String?
        @Named("allowAdvancedRecipientRoutingConditionalMetadata")
        public var allowAdvancedRecipientRoutingConditionalMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowAgentNameEmailEdit")
        public var allowAgentNameEmailEdit: String?
        @Named("allowAgentNameEmailEditMetadata")
        public var allowAgentNameEmailEditMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowAgreementActions")
        public var allowAgreementActions: String?
        @Named("allowAgreementActionsMetadata")
        public var allowAgreementActionsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowAgreementOrchestrations")
        public var allowAgreementOrchestrations: String?
        @Named("allowAgreementOrchestrationsMetadata")
        public var allowAgreementOrchestrationsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowAutoNavSettings")
        public var allowAutoNavSettings: String?
        @Named("allowAutoNavSettingsMetadata")
        public var allowAutoNavSettingsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowAutoTagging")
        public var allowAutoTagging: String?
        @Named("allowAutoTaggingMetadata")
        public var allowAutoTaggingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowBulkSend")
        public var allowBulkSend: String?
        @Named("allowBulkSendMetadata")
        public var allowBulkSendMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowBYOIDV")
        public var allowByoidv: String?
        @Named("allowBYOIDVMetadata")
        public var allowByoidvMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowCDWithdraw")
        public var allowCdWithdraw: String?
        @Named("allowCDWithdrawMetadata")
        public var allowCdWithdrawMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowConnectAgreementUI")
        public var allowConnectAgreementUi: String?
        @Named("allowConnectAgreementUIMetadata")
        public var allowConnectAgreementUiMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowConnectAuthoritativeCopyReadyEventUI")
        public var allowConnectAuthoritativeCopyReadyEventUi: String?
        @Named("allowConnectEnvelopeReminderSentEventUI")
        public var allowConnectEnvelopeReminderSentEventUi: String?
        @Named("allowConnectEnvelopeRemovedEvent")
        public var allowConnectEnvelopeRemovedEvent: String?
        @Named("allowConnectExtensionUI")
        public var allowConnectExtensionUi: String?
        @Named("allowConnectHttpListenerConfigs")
        public var allowConnectHttpListenerConfigs: String?
        @Named("AllowConnectIdentityVerificationUI")
        public var allowConnectIdentityVerificationUi: String?
        @Named("allowConnectOAuthUI")
        public var allowConnectOAuthUi: String?
        @Named("allowConnectSendFinishLater")
        public var allowConnectSendFinishLater: String?
        @Named("allowConnectSendFinishLaterMetadata")
        public var allowConnectSendFinishLaterMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowConnectUnifiedPayloadUI")
        public var allowConnectUnifiedPayloadUi: String?
        @Named("allowConnectWorkspaceUploadRequestUI")
        public var allowConnectWorkspaceUploadRequestUi: String?
        @Named("allowConsumerDisclosureOverride")
        public var allowConsumerDisclosureOverride: String?
        @Named("allowConsumerDisclosureOverrideMetadata")
        public var allowConsumerDisclosureOverrideMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowDataDownload")
        public var allowDataDownload: String?
        @Named("allowDataDownloadMetadata")
        public var allowDataDownloadMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowDelayedRouting")
        public var allowDelayedRouting: String?
        @Named("allowDelayedRoutingMetadata")
        public var allowDelayedRoutingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowDelegatedSigning")
        public var allowDelegatedSigning: String?
        @Named("allowDelegatedSigningMetadata")
        public var allowDelegatedSigningMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowDocGenDocuments")
        public var allowDocGenDocuments: String?
        @Named("allowDocGenDocumentsMetadata")
        public var allowDocGenDocumentsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowDocumentDisclosures")
        public var allowDocumentDisclosures: String?
        @Named("allowDocumentDisclosuresMetadata")
        public var allowDocumentDisclosuresMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowDocumentsOnSignedEnvelopes")
        public var allowDocumentsOnSignedEnvelopes: String?
        @Named("allowDocumentsOnSignedEnvelopesMetadata")
        public var allowDocumentsOnSignedEnvelopesMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowDocumentVisibility")
        public var allowDocumentVisibility: String?
        @Named("allowDocumentVisibilityMetadata")
        public var allowDocumentVisibilityMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowEditingEnvelopesOnBehalfOfOthers")
        public var allowEditingEnvelopesOnBehalfOfOthers: String?
        @Named("allowEditingEnvelopesOnBehalfOfOthersMetadata")
        public var allowEditingEnvelopesOnBehalfOfOthersMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowEHankoStamps")
        public var allowEHankoStamps: String?
        @Named("allowEHankoStampsMetadata")
        public var allowEHankoStampsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowENoteEOriginal")
        public var allowENoteEOriginal: String?
        @Named("allowENoteEOriginalMetadata")
        public var allowENoteEOriginalMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowEnvelopeCorrect")
        public var allowEnvelopeCorrect: String?
        @Named("allowEnvelopeCorrectMetadata")
        public var allowEnvelopeCorrectMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowEnvelopeCustodyTransfer")
        public var allowEnvelopeCustodyTransfer: String?
        @Named("allowEnvelopeCustodyTransferMetadata")
        public var allowEnvelopeCustodyTransferMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowEnvelopeCustomFields")
        public var allowEnvelopeCustomFields: String?
        @Named("allowEnvelopeCustomFieldsMetadata")
        public var allowEnvelopeCustomFieldsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowEnvelopePublishReporting")
        public var allowEnvelopePublishReporting: String?
        @Named("allowEnvelopePublishReportingMetadata")
        public var allowEnvelopePublishReportingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowEnvelopeReporting")
        public var allowEnvelopeReporting: String?
        @Named("allowEnvelopeReportingMetadata")
        public var allowEnvelopeReportingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowExpression")
        public var allowExpression: String?
        @Named("allowExpressionMetadata")
        public var allowExpressionMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowExpressSignerCertificate")
        public var allowExpressSignerCertificate: String?
        @Named("allowExpressSignerCertificateMetadata")
        public var allowExpressSignerCertificateMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowExtendedSendingResourceFile")
        public var allowExtendedSendingResourceFile: String?
        @Named("allowExtendedSendingResourceFileMetadata")
        public var allowExtendedSendingResourceFileMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowExternalLinkedAccounts")
        public var allowExternalLinkedAccounts: String?
        @Named("allowExternalLinkedAccountsMetadata")
        public var allowExternalLinkedAccountsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowExternalSignaturePad")
        public var allowExternalSignaturePad: String?
        @Named("allowExternalSignaturePadMetadata")
        public var allowExternalSignaturePadMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowFedRampIDVLevel1")
        public var allowFedRampIdvLevel1: String?
        @Named("allowFedRampIDVLevel1Metadata")
        public var allowFedRampIdvLevel1Metadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowFedRampIDVLevel2")
        public var allowFedRampIdvLevel2: String?
        @Named("allowFedRampIDVLevel2Metadata")
        public var allowFedRampIdvLevel2Metadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowIDVForEUQualifiedSignatures")
        public var allowIdvForEuQualifiedSignatures: String?
        @Named("allowIDVForEUQualifiedSignaturesMetadata")
        public var allowIdvForEuQualifiedSignaturesMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowIDVLevel1")
        public var allowIdvLevel1: String?
        @Named("allowIDVLevel1Metadata")
        public var allowIdvLevel1Metadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowIDVLevel1Trial")
        public var allowIdvLevel1Trial: String?
        @Named("allowIDVLevel1TrialMetadata")
        public var allowIdvLevel1TrialMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowIDVLevel2")
        public var allowIdvLevel2: String?
        @Named("allowIDVLevel2Metadata")
        public var allowIdvLevel2Metadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowIDVLevel3")
        public var allowIdvLevel3: String?
        @Named("allowIDVLevel3Metadata")
        public var allowIdvLevel3Metadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowIDVPlatform")
        public var allowIdvPlatform: String?
        @Named("allowIDVPlatformMetadata")
        public var allowIdvPlatformMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowIdvRiskAssessment")
        public var allowIdvRiskAssessment: String?
        @Named("allowIdvRiskAssessmentMetadata")
        public var allowIdvRiskAssessmentMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowInPerson")
        public var allowInPerson: String?
        @Named("allowInPersonElectronicNotary")
        public var allowInPersonElectronicNotary: String?
        @Named("allowInPersonElectronicNotaryMetadata")
        public var allowInPersonElectronicNotaryMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowInPersonMetadata")
        public var allowInPersonMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowManagedStamps")
        public var allowManagedStamps: String?
        @Named("allowManagedStampsMetadata")
        public var allowManagedStampsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowManagingEnvelopesOnBehalfOfOthers")
        public var allowManagingEnvelopesOnBehalfOfOthers: String?
        @Named("allowManagingEnvelopesOnBehalfOfOthersMetadata")
        public var allowManagingEnvelopesOnBehalfOfOthersMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowMarkup")
        public var allowMarkup: String?
        @Named("allowMarkupMetadata")
        public var allowMarkupMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowMemberTimeZone")
        public var allowMemberTimeZone: String?
        @Named("allowMemberTimeZoneMetadata")
        public var allowMemberTimeZoneMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowMergeFields")
        public var allowMergeFields: String?
        @Named("allowMergeFieldsMetadata")
        public var allowMergeFieldsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowMultipleBrandProfiles")
        public var allowMultipleBrandProfiles: String?
        @Named("allowMultipleBrandProfilesMetadata")
        public var allowMultipleBrandProfilesMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowMultipleSignerAttachments")
        public var allowMultipleSignerAttachments: String?
        @Named("allowMultipleSignerAttachmentsMetadata")
        public var allowMultipleSignerAttachmentsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowNonUSPhoneAuth")
        public var allowNonUsPhoneAuth: String?
        @Named("allowNonUSPhoneAuthMetadata")
        public var allowNonUsPhoneAuthMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowOcrOfEnvelopeDocuments")
        public var allowOcrOfEnvelopeDocuments: String?
        @Named("allowOcrOfEnvelopeDocumentsMetadata")
        public var allowOcrOfEnvelopeDocumentsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowOfflineSigning")
        public var allowOfflineSigning: String?
        @Named("allowOfflineSigningMetadata")
        public var allowOfflineSigningMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowOnlyStandaloneWebForms")
        public var allowOnlyStandaloneWebForms: String?
        @Named("allowOnlyStandaloneWebFormsMetadata")
        public var allowOnlyStandaloneWebFormsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowOpenTrustSignerCertificate")
        public var allowOpenTrustSignerCertificate: String?
        @Named("allowOpenTrustSignerCertificateMetadata")
        public var allowOpenTrustSignerCertificateMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowOrganizationBranding")
        public var allowOrganizationBranding: String?
        @Named("allowOrganizationBrandingMetadata")
        public var allowOrganizationBrandingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowOrganizationDocusignMonitor")
        public var allowOrganizationDocusignMonitor: String?
        @Named("allowOrganizationDocusignMonitorFree")
        public var allowOrganizationDocusignMonitorFree: String?
        @Named("allowOrganizationDocusignMonitorFreeMetadata")
        public var allowOrganizationDocusignMonitorFreeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowOrganizationDocusignMonitorMetadata")
        public var allowOrganizationDocusignMonitorMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowOrganizationDomainUserManagement")
        public var allowOrganizationDomainUserManagement: String?
        @Named("allowOrganizationDomainUserManagementMetadata")
        public var allowOrganizationDomainUserManagementMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowOrganizations")
        public var allowOrganizations: String?
        @Named("allowOrganizationsMetadata")
        public var allowOrganizationsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowOrganizationSsoManagement")
        public var allowOrganizationSsoManagement: String?
        @Named("allowOrganizationSsoManagementMetadata")
        public var allowOrganizationSsoManagementMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowOrganizationToUseInPersonElectronicNotary")
        public var allowOrganizationToUseInPersonElectronicNotary: String?
        @Named("allowOrganizationToUseInPersonElectronicNotaryMetadata")
        public var allowOrganizationToUseInPersonElectronicNotaryMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowOrganizationToUseRemoteNotary")
        public var allowOrganizationToUseRemoteNotary: String?
        @Named("allowOrganizationToUseRemoteNotaryMetadata")
        public var allowOrganizationToUseRemoteNotaryMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowOrganizationToUseThirdPartyElectronicNotary")
        public var allowOrganizationToUseThirdPartyElectronicNotary: String?
        @Named("allowOrganizationToUseThirdPartyElectronicNotaryMetadata")
        public var allowOrganizationToUseThirdPartyElectronicNotaryMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowParticipantRecipientType")
        public var allowParticipantRecipientType: String?
        @Named("allowParticipantRecipientTypeMetadata")
        public var allowParticipantRecipientTypeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowPaymentProcessing")
        public var allowPaymentProcessing: String?
        @Named("allowPaymentProcessingMetadata")
        public var allowPaymentProcessingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowPendingDestinationUrlEdition")
        public var allowPendingDestinationUrlEdition: String?
        @Named("allowPendingDestinationUrlEditionMetadata")
        public var allowPendingDestinationUrlEditionMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowPerformanceAnalytics")
        public var allowPerformanceAnalytics: String?
        @Named("allowPerformanceAnalyticsMetadata")
        public var allowPerformanceAnalyticsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowPhoneAuthentication")
        public var allowPhoneAuthentication: String?
        @Named("allowPhoneAuthenticationMetadata")
        public var allowPhoneAuthenticationMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowPhoneAuthOverride")
        public var allowPhoneAuthOverride: String?
        @Named("allowPhoneAuthOverrideMetadata")
        public var allowPhoneAuthOverrideMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowPrivateSigningGroups")
        public var allowPrivateSigningGroups: String?
        @Named("allowPrivateSigningGroupsMetadata")
        public var allowPrivateSigningGroupsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowRecipientConnect")
        public var allowRecipientConnect: String?
        @Named("allowRecipientConnectMetadata")
        public var allowRecipientConnectMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowReminders")
        public var allowReminders: String?
        @Named("allowRemindersMetadata")
        public var allowRemindersMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowRemoteNotary")
        public var allowRemoteNotary: String?
        @Named("allowRemoteNotaryMetadata")
        public var allowRemoteNotaryMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowResourceFileBranding")
        public var allowResourceFileBranding: String?
        @Named("allowResourceFileBrandingMetadata")
        public var allowResourceFileBrandingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowSafeBioPharmaSignerCertificate")
        public var allowSafeBioPharmaSignerCertificate: String?
        @Named("allowSafeBioPharmaSignerCertificateMetadata")
        public var allowSafeBioPharmaSignerCertificateMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowScheduledSending")
        public var allowScheduledSending: String?
        @Named("allowScheduledSendingMetadata")
        public var allowScheduledSendingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowSecurityAppliance")
        public var allowSecurityAppliance: String?
        @Named("allowSecurityApplianceMetadata")
        public var allowSecurityApplianceMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowSendingEnvelopesOnBehalfOfOthers")
        public var allowSendingEnvelopesOnBehalfOfOthers: String?
        @Named("allowSendingEnvelopesOnBehalfOfOthersMetadata")
        public var allowSendingEnvelopesOnBehalfOfOthersMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowSendToCertifiedDelivery")
        public var allowSendToCertifiedDelivery: String?
        @Named("allowSendToCertifiedDeliveryMetadata")
        public var allowSendToCertifiedDeliveryMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowSendToIntermediary")
        public var allowSendToIntermediary: String?
        @Named("allowSendToIntermediaryMetadata")
        public var allowSendToIntermediaryMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowServerTemplates")
        public var allowServerTemplates: String?
        @Named("allowServerTemplatesMetadata")
        public var allowServerTemplatesMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowSetEmbeddedRecipientStartURL")
        public var allowSetEmbeddedRecipientStartUrl: String?
        @Named("allowSetEmbeddedRecipientStartURLMetadata")
        public var allowSetEmbeddedRecipientStartUrlMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowSharedTabs")
        public var allowSharedTabs: String?
        @Named("allowSharedTabsMetadata")
        public var allowSharedTabsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowSignatureStamps")
        public var allowSignatureStamps: String?
        @Named("allowSignatureStampsMetadata")
        public var allowSignatureStampsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowSignDocumentFromHomePage")
        public var allowSignDocumentFromHomePage: String?
        @Named("allowSignDocumentFromHomePageMetadata")
        public var allowSignDocumentFromHomePageMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowSignerReassign")
        public var allowSignerReassign: String?
        @Named("allowSignerReassignMetadata")
        public var allowSignerReassignMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowSignerReassignOverride")
        public var allowSignerReassignOverride: String?
        @Named("allowSignerReassignOverrideMetadata")
        public var allowSignerReassignOverrideMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowSigningExtensions")
        public var allowSigningExtensions: String?
        @Named("allowSigningExtensionsMetadata")
        public var allowSigningExtensionsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowSigningGroups")
        public var allowSigningGroups: String?
        @Named("allowSigningGroupsMetadata")
        public var allowSigningGroupsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowSigningInsights")
        public var allowSigningInsights: String?
        @Named("allowSigningInsightsMetadata")
        public var allowSigningInsightsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowSigningRadioDeselect")
        public var allowSigningRadioDeselect: String?
        @Named("allowSigningRadioDeselectMetadata")
        public var allowSigningRadioDeselectMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowSignNow")
        public var allowSignNow: String?
        @Named("allowSignNowMetadata")
        public var allowSignNowMetadata: String?
        @Named("allowSMSDelivery")
        public var allowSmsDelivery: String?
        @Named("allowSMSDeliveryMetadata")
        public var allowSmsDeliveryMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowSocialIdLogin")
        public var allowSocialIdLogin: String?
        @Named("allowSocialIdLoginMetadata")
        public var allowSocialIdLoginMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowSupplementalDocuments")
        public var allowSupplementalDocuments: String?
        @Named("allowSupplementalDocumentsMetadata")
        public var allowSupplementalDocumentsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowThirdPartyElectronicNotary")
        public var allowThirdPartyElectronicNotary: String?
        @Named("allowThirdPartyElectronicNotaryMetadata")
        public var allowThirdPartyElectronicNotaryMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowTransactionsWorkspace")
        public var allowTransactionsWorkspace: String?
        @Named("allowTransactionsWorkspaceMetadata")
        public var allowTransactionsWorkspaceMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowTransactionsWorkspaceOriginal")
        public var allowTransactionsWorkspaceOriginal: String?
        @Named("allowTransactionsWorkspaceOriginalMetadata")
        public var allowTransactionsWorkspaceOriginalMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowUsersToAccessDirectory")
        public var allowUsersToAccessDirectory: String?
        @Named("allowUsersToAccessDirectoryMetadata")
        public var allowUsersToAccessDirectoryMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowValueInsights")
        public var allowValueInsights: String?
        @Named("allowValueInsightsMetadata")
        public var allowValueInsightsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowWebForms")
        public var allowWebForms: String?
        @Named("allowWebFormsMetadata")
        public var allowWebFormsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowWhatsAppDelivery")
        public var allowWhatsAppDelivery: String?
        @Named("allowWhatsAppDeliveryMetadata")
        public var allowWhatsAppDeliveryMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("anchorPopulationScope")
        public var anchorPopulationScope: String?
        @Named("anchorPopulationScopeMetadata")
        public var anchorPopulationScopeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("anchorTagVersionedPlacementEnabled")
        public var anchorTagVersionedPlacementEnabled: String?
        @Named("anchorTagVersionedPlacementMetadataEnabled")
        public var anchorTagVersionedPlacementMetadataEnabled: Docusign.Esignature.SettingsMetadata?
        @Named("attachCompletedEnvelope")
        public var attachCompletedEnvelope: String?
        @Named("attachCompletedEnvelopeMetadata")
        public var attachCompletedEnvelopeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("authenticationCheck")
        public var authenticationCheck: String?
        @Named("authenticationCheckMetadata")
        public var authenticationCheckMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("autoNavRule")
        public var autoNavRule: String?
        @Named("autoNavRuleMetadata")
        public var autoNavRuleMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("autoProvisionSignerAccount")
        public var autoProvisionSignerAccount: String?
        @Named("autoProvisionSignerAccountMetadata")
        public var autoProvisionSignerAccountMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("bccEmailArchive")
        public var bccEmailArchive: String?
        @Named("bccEmailArchiveMetadata")
        public var bccEmailArchiveMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("betaSwitchConfiguration")
        public var betaSwitchConfiguration: String?
        @Named("betaSwitchConfigurationMetadata")
        public var betaSwitchConfigurationMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("billingAddress")
        public var billingAddress: Docusign.Esignature.AddressInformation?
        @Named("billingAddressMetadata")
        public var billingAddressMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("bulkSend")
        public var bulkSend: String?
        @Named("bulkSendActionResendLimit")
        public var bulkSendActionResendLimit: String?
        @Named("bulkSendMaxCopiesInBatch")
        public var bulkSendMaxCopiesInBatch: String?
        @Named("bulkSendMaxUnprocessedEnvelopesCount")
        public var bulkSendMaxUnprocessedEnvelopesCount: String?
        @Named("bulkSendMetadata")
        public var bulkSendMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canSelfBrandSend")
        public var canSelfBrandSend: String?
        @Named("canSelfBrandSendMetadata")
        public var canSelfBrandSendMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canSelfBrandSign")
        public var canSelfBrandSign: String?
        @Named("canSelfBrandSignMetadata")
        public var canSelfBrandSignMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canUseSalesforceOAuth")
        public var canUseSalesforceOAuth: String?
        @Named("canUseSalesforceOAuthMetadata")
        public var canUseSalesforceOAuthMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("captureVoiceRecording")
        public var captureVoiceRecording: String?
        @Named("captureVoiceRecordingMetadata")
        public var captureVoiceRecordingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("cfr21SimplifiedSigningEnabled")
        public var cfr21SimplifiedSigningEnabled: String?
        @Named("cfr21SimplifiedSigningEnabledMetadata")
        public var cfr21SimplifiedSigningEnabledMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("cfrUseWideImage")
        public var cfrUseWideImage: String?
        @Named("cfrUseWideImageMetadata")
        public var cfrUseWideImageMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("checkForMultipleAdminsOnAccount")
        public var checkForMultipleAdminsOnAccount: String?
        @Named("checkForMultipleAdminsOnAccountMetadata")
        public var checkForMultipleAdminsOnAccountMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("chromeSignatureEnabled")
        public var chromeSignatureEnabled: String?
        @Named("chromeSignatureEnabledMetadata")
        public var chromeSignatureEnabledMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("cloudReady")
        public var cloudReady: String?
        @Named("commentEmailShowMessageText")
        public var commentEmailShowMessageText: String?
        @Named("commentEmailShowMessageTextMetadata")
        public var commentEmailShowMessageTextMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("commentsAllowEnvelopeOverride")
        public var commentsAllowEnvelopeOverride: String?
        @Named("commentsAllowEnvelopeOverrideMetadata")
        public var commentsAllowEnvelopeOverrideMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("conditionalFieldsEnabled")
        public var conditionalFieldsEnabled: String?
        @Named("conditionalFieldsEnabledMetadata")
        public var conditionalFieldsEnabledMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("consumerDisclosureFrequency")
        public var consumerDisclosureFrequency: String?
        @Named("consumerDisclosureFrequencyMetadata")
        public var consumerDisclosureFrequencyMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("convertPdfFields")
        public var convertPdfFields: String?
        @Named("convertPdfFieldsMetadata")
        public var convertPdfFieldsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("customExtractionPlanLevels")
        public var customExtractionPlanLevels: String?
        @Named("customExtractionPlanLevelsMetadata")
        public var customExtractionPlanLevelsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("dataPopulationScope")
        public var dataPopulationScope: String?
        @Named("dataPopulationScopeMetadata")
        public var dataPopulationScopeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("defaultSigningResponsiveView")
        public var defaultSigningResponsiveView: String?
        @Named("defaultSigningResponsiveViewMetadata")
        public var defaultSigningResponsiveViewMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("defaultSigningResponsiveViewUseGrade")
        public var defaultSigningResponsiveViewUseGrade: String?
        @Named("defaultSigningResponsiveViewUseGradeMetadata")
        public var defaultSigningResponsiveViewUseGradeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("defaultToAdvancedEnvelopesFilterForm")
        public var defaultToAdvancedEnvelopesFilterForm: String?
        @Named("defaultToAdvancedEnvelopesFilterFormMetadata")
        public var defaultToAdvancedEnvelopesFilterFormMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("disableAutoTemplateMatching")
        public var disableAutoTemplateMatching: String?
        @Named("disableAutoTemplateMatchingMetadata")
        public var disableAutoTemplateMatchingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("disableLegacyKba")
        public var disableLegacyKba: String?
        @Named("disableLegacyKbaMetadata")
        public var disableLegacyKbaMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("disableLegacySharedEnvelopes")
        public var disableLegacySharedEnvelopes: String?
        @Named("disableLegacySharedEnvelopesMetadata")
        public var disableLegacySharedEnvelopesMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("disableMobileApp")
        public var disableMobileApp: String?
        @Named("disableMobileAppMetadata")
        public var disableMobileAppMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("disableMobilePushNotifications")
        public var disableMobilePushNotifications: String?
        @Named("disableMobilePushNotificationsMetadata")
        public var disableMobilePushNotificationsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("disableMobileSending")
        public var disableMobileSending: String?
        @Named("disableMobileSendingMetadata")
        public var disableMobileSendingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("disableMultipleSessions")
        public var disableMultipleSessions: String?
        @Named("disableMultipleSessionsMetadata")
        public var disableMultipleSessionsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("disablePurgeNotificationsForSenderMetadata")
        public var disablePurgeNotificationsForSenderMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("disableSignerCertView")
        public var disableSignerCertView: String?
        @Named("disableSignerCertViewMetadata")
        public var disableSignerCertViewMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("disableSignerHistoryView")
        public var disableSignerHistoryView: String?
        @Named("disableSignerHistoryViewMetadata")
        public var disableSignerHistoryViewMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("disableStyleSignature")
        public var disableStyleSignature: String?
        @Named("disableStyleSignatureMetadata")
        public var disableStyleSignatureMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("disableUploadSignature")
        public var disableUploadSignature: String?
        @Named("disableUploadSignatureMetadata")
        public var disableUploadSignatureMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("disableUserSharing")
        public var disableUserSharing: String?
        @Named("disableUserSharingMetadata")
        public var disableUserSharingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("displayBetaSwitch")
        public var displayBetaSwitch: String?
        @Named("displayBetaSwitchMetadata")
        public var displayBetaSwitchMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("documentConversionRestrictions")
        public var documentConversionRestrictions: String?
        @Named("documentConversionRestrictionsMetadata")
        public var documentConversionRestrictionsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("documentRetention")
        public var documentRetention: String?
        @Named("documentRetentionMetadata")
        public var documentRetentionMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("documentRetentionPurgeTabs")
        public var documentRetentionPurgeTabs: String?
        @Named("documentVisibility")
        public var documentVisibility: String?
        @Named("documentVisibilityMetadata")
        public var documentVisibilityMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("draftEnvelopeRetention")
        public var draftEnvelopeRetention: String?
        @Named("draftEnvelopeRetentionMetadata")
        public var draftEnvelopeRetentionMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("dss_SIGN_28411_EnableLeavePagePrompt_RadminOption")
        public var dssSign28411EnableLeavePagePromptRadminOption: String?
        @Named("dss_SIGN_29182_SlideUpBar_RadminOption")
        public var dssSign29182SlideUpBarRadminOption: String?
        @Named("emailTemplateVersion")
        public var emailTemplateVersion: String?
        @Named("emailTemplateVersionMetadata")
        public var emailTemplateVersionMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableAccessCodeGenerator")
        public var enableAccessCodeGenerator: String?
        @Named("enableAccessCodeGeneratorMetadata")
        public var enableAccessCodeGeneratorMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableAccountWideSearch")
        public var enableAccountWideSearch: String?
        @Named("enableAccountWideSearchMetadata")
        public var enableAccountWideSearchMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableAdditionalAdvancedWebFormsFeatures")
        public var enableAdditionalAdvancedWebFormsFeatures: String?
        @Named("enableAdditionalAdvancedWebFormsFeaturesMetadata")
        public var enableAdditionalAdvancedWebFormsFeaturesMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableAdmHealthcare")
        public var enableAdmHealthcare: String?
        @Named("enableAdmHealthcareMetadata")
        public var enableAdmHealthcareMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableAdvancedEnvelopesSearch")
        public var enableAdvancedEnvelopesSearch: String?
        @Named("enableAdvancedEnvelopesSearchMetadata")
        public var enableAdvancedEnvelopesSearchMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableAdvancedPayments")
        public var enableAdvancedPayments: String?
        @Named("enableAdvancedPaymentsMetadata")
        public var enableAdvancedPaymentsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableAdvancedPowerForms")
        public var enableAdvancedPowerForms: String?
        @Named("enableAdvancedPowerFormsMetadata")
        public var enableAdvancedPowerFormsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableAdvancedSearch")
        public var enableAdvancedSearch: String?
        @Named("enableAdvancedSearchMetadata")
        public var enableAdvancedSearchMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableAgreementActionsForCLM")
        public var enableAgreementActionsForClm: String?
        @Named("enableAgreementActionsForCLMMetadata")
        public var enableAgreementActionsForClmMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableAgreementActionsForESign")
        public var enableAgreementActionsForESign: String?
        @Named("enableAgreementActionsForESignMetadata")
        public var enableAgreementActionsForESignMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableAgreementDeskAdvanced")
        public var enableAgreementDeskAdvanced: String?
        @Named("enableAgreementDeskAdvancedMetaData")
        public var enableAgreementDeskAdvancedMetaData: Docusign.Esignature.SettingsMetadata?
        @Named("enableAIAgents")
        public var enableAiAgents: String?
        @Named("enableAIAgentsMetadata")
        public var enableAiAgentsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableAIContractReview")
        public var enableAiContractReview: String?
        @Named("enableAIContractReviewMetadata")
        public var enableAiContractReviewMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableAISenderMessage")
        public var enableAiSenderMessage: String?
        @Named("enableAISenderMessageMetadata")
        public var enableAiSenderMessageMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableAISuggestedFields")
        public var enableAiSuggestedFields: String?
        @Named("enableAISuggestedFieldsAutoPlace")
        public var enableAiSuggestedFieldsAutoPlace: String?
        @Named("enableAISuggestedFieldsAutoPlaceMetadata")
        public var enableAiSuggestedFieldsAutoPlaceMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableAISuggestedFieldsMetadata")
        public var enableAiSuggestedFieldsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableAutoNav")
        public var enableAutoNav: String?
        @Named("enableAutoNavMetadata")
        public var enableAutoNavMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableBatchUpdateEnvelopeTypes")
        public var enableBatchUpdateEnvelopeTypes: String?
        @Named("enableBatchUpdateEnvelopeTypesMetadata")
        public var enableBatchUpdateEnvelopeTypesMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableBccDummyLink")
        public var enableBccDummyLink: String?
        @Named("enableBccDummyLinkMetadata")
        public var enableBccDummyLinkMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableCacPivSignatureGroup")
        public var enableCacPivSignatureGroup: String?
        @Named("enableCacPivSignatureGroupMetadata")
        public var enableCacPivSignatureGroupMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableCalculatedFields")
        public var enableCalculatedFields: String?
        @Named("enableCalculatedFieldsMetadata")
        public var enableCalculatedFieldsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableCFRRapidSigningEmbeddedAuth")
        public var enableCfrRapidSigningEmbeddedAuth: String?
        @Named("enableCFRRapidSigningEmbeddedAuthMetadata")
        public var enableCfrRapidSigningEmbeddedAuthMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableClickPlus")
        public var enableClickPlus: String?
        @Named("enableClickPlusConditionalContent")
        public var enableClickPlusConditionalContent: String?
        @Named("enableClickPlusConditionalContentMetaData")
        public var enableClickPlusConditionalContentMetaData: Docusign.Esignature.SettingsMetadata?
        @Named("enableClickPlusCustomFields")
        public var enableClickPlusCustomFields: String?
        @Named("enableClickPlusCustomFieldsMetaData")
        public var enableClickPlusCustomFieldsMetaData: Docusign.Esignature.SettingsMetadata?
        @Named("enableClickPlusCustomStyle")
        public var enableClickPlusCustomStyle: String?
        @Named("enableClickPlusCustomStyleMetaData")
        public var enableClickPlusCustomStyleMetaData: Docusign.Esignature.SettingsMetadata?
        @Named("enableClickPlusDynamicContent")
        public var enableClickPlusDynamicContent: String?
        @Named("enableClickPlusDynamicContentMetaData")
        public var enableClickPlusDynamicContentMetaData: Docusign.Esignature.SettingsMetadata?
        @Named("enableClickPlusMetaData")
        public var enableClickPlusMetaData: Docusign.Esignature.SettingsMetadata?
        @Named("enableClickwraps")
        public var enableClickwraps: String?
        @Named("enableClickwrapsMetadata")
        public var enableClickwrapsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableCombinedPDFDownloadForSBS")
        public var enableCombinedPdfDownloadForSbs: String?
        @Named("enableCommentsHistoryDownloadInSigning")
        public var enableCommentsHistoryDownloadInSigning: String?
        @Named("enableCommentsHistoryDownloadInSigningMetadata")
        public var enableCommentsHistoryDownloadInSigningMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableContactSuggestions")
        public var enableContactSuggestions: String?
        @Named("enableContactSuggestionsMetadata")
        public var enableContactSuggestionsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableContentSearch")
        public var enableContentSearch: String?
        @Named("enableContentSearchMetadata")
        public var enableContentSearchMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableCoupaCoreExtension")
        public var enableCoupaCoreExtension: String?
        @Named("enableCoupaCoreExtensionMetadata")
        public var enableCoupaCoreExtensionMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableCoupaIAMConnector")
        public var enableCoupaIamConnector: String?
        @Named("enableCoupaIAMConnectorMetadata")
        public var enableCoupaIamConnectorMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableCustomDataVerificationExtensions")
        public var enableCustomDataVerificationExtensions: String?
        @Named("enableCustomDataVerificationExtensionsMetadata")
        public var enableCustomDataVerificationExtensionsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableCustomerSatisfactionMetricTracking")
        public var enableCustomerSatisfactionMetricTracking: String?
        @Named("enableCustomerSatisfactionMetricTrackingMetadata")
        public var enableCustomerSatisfactionMetricTrackingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableDataVerificationExtensions")
        public var enableDataVerificationExtensions: String?
        @Named("enableDataVerificationExtensionsMetadata")
        public var enableDataVerificationExtensionsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableDocumentTemplateLibrary")
        public var enableDocumentTemplateLibrary: String?
        @Named("enableDocumentTemplateLibraryMetadata")
        public var enableDocumentTemplateLibraryMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableDSigEUAdvancedPens")
        public var enableDSigEuAdvancedPens: String?
        @Named("enableDSigEUAdvancedPensMetadata")
        public var enableDSigEuAdvancedPensMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableDSigExpressPens")
        public var enableDSigExpressPens: String?
        @Named("enableDSigExpressPensMetadata")
        public var enableDSigExpressPensMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableDSigIDCheckForAESPens")
        public var enableDSigIdCheckForAesPens: String?
        @Named("enableDSigIDCheckForAESPensMetadata")
        public var enableDSigIdCheckForAesPensMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableDSigIDCheckInPersonForQESPens")
        public var enableDSigIdCheckInPersonForQesPens: String?
        @Named("enableDSigIDCheckInPersonForQESPensMetadata")
        public var enableDSigIdCheckInPersonForQesPensMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableDSigIDCheckRemoteForQESPens")
        public var enableDSigIdCheckRemoteForQesPens: String?
        @Named("enableDSigIDCheckRemoteForQESPensMetadata")
        public var enableDSigIdCheckRemoteForQesPensMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableDSigIDVerificationPens")
        public var enableDSigIdVerificationPens: String?
        @Named("enableDSigIDVerificationPensMetadata")
        public var enableDSigIdVerificationPensMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableDSigIDVerificationPremierPens")
        public var enableDSigIdVerificationPremierPens: String?
        @Named("enableDSigIDVerificationPremierPensMetadata")
        public var enableDSigIdVerificationPremierPensMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableDSigPenGroupEuQes")
        public var enableDSigPenGroupEuQes: String?
        @Named("enableDSigPenGroupEuQesMetadata")
        public var enableDSigPenGroupEuQesMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableDSigPlgEuQesPens")
        public var enableDSigPlgEuQesPens: String?
        @Named("enableDSigPlgEuQesPensMetadata")
        public var enableDSigPlgEuQesPensMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableDSPro")
        public var enableDsPro: String?
        @Named("enableDSProMetadata")
        public var enableDsProMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableEnforceTlsEmailsSettingMetadata")
        public var enableEnforceTlsEmailsSettingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableEnvelopeStampingByAccountAdmin")
        public var enableEnvelopeStampingByAccountAdmin: String?
        @Named("enableEnvelopeStampingByAccountAdminMetadata")
        public var enableEnvelopeStampingByAccountAdminMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableEnvelopeStampingByDSAdmin")
        public var enableEnvelopeStampingByDsAdmin: String?
        @Named("enableEnvelopeStampingByDSAdminMetadata")
        public var enableEnvelopeStampingByDsAdminMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableESignAPIHourlyLimitManagement")
        public var enableESignApiHourlyLimitManagement: String?
        @Named("enableESignAPIHourlyLimitManagementMetadata")
        public var enableESignApiHourlyLimitManagementMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableEsignCommunities")
        public var enableEsignCommunities: String?
        @Named("enableEsignCommunitiesMetadata")
        public var enableEsignCommunitiesMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableEsignTaskList")
        public var enableEsignTaskList: String?
        @Named("enableEsignTaskListMetadata")
        public var enableEsignTaskListMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableGenerationWith3PIntegration")
        public var enableGenerationWith3PIntegration: String?
        @Named("enableGenerationWith3PIntegrationMetaData")
        public var enableGenerationWith3PIntegrationMetaData: Docusign.Esignature.SettingsMetadata?
        @Named("enableGreenhouseApp")
        public var enableGreenhouseApp: String?
        @Named("enableGreenhouseAppMetadata")
        public var enableGreenhouseAppMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableI9OnDemand")
        public var enableI9OnDemand: String?
        @Named("enableI9OnDemandMetadata")
        public var enableI9OnDemandMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableIAMClauseLibrary")
        public var enableIamClauseLibrary: String?
        @Named("enableIAMClauseLibraryMetadata")
        public var enableIamClauseLibraryMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableIAMforXEmbeddedUX")
        public var enableIaMforXEmbeddedUx: String?
        @Named("enableIAMforXEmbeddedUXMetadata")
        public var enableIaMforXEmbeddedUxMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableIDFxAccountlessSMSAuthForPart11")
        public var enableIdfxAccountlessSmsAuthForPart11: String?
        @Named("enableIDFxAccountlessSMSAuthForPart11Metadata")
        public var enableIdfxAccountlessSmsAuthForPart11Metadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableIDFxIntuitKBA")
        public var enableIdfxIntuitKba: String?
        @Named("enableIDFxIntuitKBAMetadata")
        public var enableIdfxIntuitKbaMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableIDFxPhoneAuthentication")
        public var enableIdfxPhoneAuthentication: String?
        @Named("enableIDFxPhoneAuthenticationMetadata")
        public var enableIdfxPhoneAuthenticationMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableIdfxPhoneAuthSignatureAuthStatus")
        public var enableIdfxPhoneAuthSignatureAuthStatus: String?
        @Named("enableIdfxPhoneAuthSignatureAuthStatusMetadata")
        public var enableIdfxPhoneAuthSignatureAuthStatusMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableInboxBrowseViewsPoweredByElasticSearch")
        public var enableInboxBrowseViewsPoweredByElasticSearch: String?
        @Named("enableInboxBrowseViewsPoweredByElasticSearchMetadata")
        public var enableInboxBrowseViewsPoweredByElasticSearchMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableInboxRelevanceSort")
        public var enableInboxRelevanceSort: String?
        @Named("enableInboxRelevanceSortMetadata")
        public var enableInboxRelevanceSortMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableInBrowserEditor")
        public var enableInBrowserEditor: String?
        @Named("enableInBrowserEditorMetadata")
        public var enableInBrowserEditorMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableKeyTermsSuggestionsByDocumentType")
        public var enableKeyTermsSuggestionsByDocumentType: String?
        @Named("enableKeyTermsSuggestionsByDocumentTypeMetadata")
        public var enableKeyTermsSuggestionsByDocumentTypeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableLargeFileSupport")
        public var enableLargeFileSupport: String?
        @Named("enableLargeFileSupportMetadata")
        public var enableLargeFileSupportMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableLegacySharedEnvelopes")
        public var enableLegacySharedEnvelopes: String?
        @Named("enableLegacySharedEnvelopesMetadata")
        public var enableLegacySharedEnvelopesMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableLicenseManagement")
        public var enableLicenseManagement: String?
        @Named("enableLicenseManagementMetadata")
        public var enableLicenseManagementMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableMicrosoftDynamics365Extension")
        public var enableMicrosoftDynamics365Extension: String?
        @Named("enableMicrosoftDynamics365ExtensionMetadata")
        public var enableMicrosoftDynamics365ExtensionMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableMultiUserRepositoryFeatures")
        public var enableMultiUserRepositoryFeatures: String?
        @Named("enableMultiUserRepositoryFeaturesMetadata")
        public var enableMultiUserRepositoryFeaturesMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableNavigatorAPIDataIn")
        public var enableNavigatorApiDataIn: String?
        @Named("enableNavigatorAPIDataInMetadata")
        public var enableNavigatorApiDataInMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableNavigatorAPIDataOut")
        public var enableNavigatorApiDataOut: String?
        @Named("enableNavigatorAPIDataOutMetadata")
        public var enableNavigatorApiDataOutMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableNavigatorAPIUtilities")
        public var enableNavigatorApiUtilities: String?
        @Named("enableNavigatorAPIUtilitiesMetadata")
        public var enableNavigatorApiUtilitiesMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableNavigatorForHR")
        public var enableNavigatorForHr: String?
        @Named("enableNavigatorForHRMetadata")
        public var enableNavigatorForHrMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableNavigatorHierarchyAI")
        public var enableNavigatorHierarchyAi: String?
        @Named("enableNavigatorHierarchyAIMetadata")
        public var enableNavigatorHierarchyAiMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableNavigatorPartialIngestion")
        public var enableNavigatorPartialIngestion: String?
        @Named("enableNavigatorPartialIngestionMetadata")
        public var enableNavigatorPartialIngestionMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableNavigatorTrial")
        public var enableNavigatorTrial: String?
        @Named("enableNavigatorTrialMetadata")
        public var enableNavigatorTrialMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableNotaryOnDemandWitness")
        public var enableNotaryOnDemandWitness: String?
        @Named("enableNotaryOnDemandWitnessMetadata")
        public var enableNotaryOnDemandWitnessMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableObligationManagement")
        public var enableObligationManagement: String?
        @Named("enableObligationManagementMetadata")
        public var enableObligationManagementMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableParticipantRecipientSettingMetadata")
        public var enableParticipantRecipientSettingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enablePaymentProcessing")
        public var enablePaymentProcessing: String?
        @Named("enablePaymentProcessingMetadata")
        public var enablePaymentProcessingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enablePDFAConversion")
        public var enablePdfaConversion: String?
        @Named("enablePDFAConversionMetadata")
        public var enablePdfaConversionMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enablePowerForm")
        public var enablePowerForm: String?
        @Named("enablePowerFormDirect")
        public var enablePowerFormDirect: String?
        @Named("enablePowerFormDirectMetadata")
        public var enablePowerFormDirectMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enablePowerFormMetadata")
        public var enablePowerFormMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enablePremiumDataVerificationExtensions")
        public var enablePremiumDataVerificationExtensions: String?
        @Named("enablePremiumDataVerificationExtensionsMetadata")
        public var enablePremiumDataVerificationExtensionsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableRecipientDomainValidation")
        public var enableRecipientDomainValidation: String?
        @Named("enableRecipientDomainValidationMetadata")
        public var enableRecipientDomainValidationMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableRecipientMayProvidePhoneNumber")
        public var enableRecipientMayProvidePhoneNumber: String?
        @Named("enableRecipientMayProvidePhoneNumberMetadata")
        public var enableRecipientMayProvidePhoneNumberMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableReportLinks")
        public var enableReportLinks: String?
        @Named("enableReportLinksMetadata")
        public var enableReportLinksMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableRequireSignOnPaper")
        public var enableRequireSignOnPaper: String?
        @Named("enableRequireSignOnPaperMetadata")
        public var enableRequireSignOnPaperMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableReservedDomain")
        public var enableReservedDomain: String?
        @Named("enableReservedDomainMetadata")
        public var enableReservedDomainMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableResponsiveSigning")
        public var enableResponsiveSigning: String?
        @Named("enableResponsiveSigningMetadata")
        public var enableResponsiveSigningMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableReviewerEventsSetting")
        public var enableReviewerEventsSetting: String?
        @Named("enableReviewerEventsSettingMetadata")
        public var enableReviewerEventsSettingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableSAPAribaExtension")
        public var enableSapAribaExtension: String?
        @Named("enableSAPAribaExtensionMetaData")
        public var enableSapAribaExtensionMetaData: Docusign.Esignature.SettingsMetadata?
        @Named("enableScheduledRelease")
        public var enableScheduledRelease: String?
        @Named("enableScheduledReleaseMetadata")
        public var enableScheduledReleaseMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableSearchServiceAzureUri")
        public var enableSearchServiceAzureUri: String?
        @Named("enableSearchServiceAzureUriMetadata")
        public var enableSearchServiceAzureUriMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableSearchSiteSpecificApi")
        public var enableSearchSiteSpecificApi: String?
        @Named("enableSearchSiteSpecificApiMetadata")
        public var enableSearchSiteSpecificApiMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableSendingTagsFontSettings")
        public var enableSendingTagsFontSettings: String?
        @Named("enableSendingTagsFontSettingsMetadata")
        public var enableSendingTagsFontSettingsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableSendToAgent")
        public var enableSendToAgent: String?
        @Named("enableSendToAgentMetadata")
        public var enableSendToAgentMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableSendToIntermediary")
        public var enableSendToIntermediary: String?
        @Named("enableSendToIntermediaryMetadata")
        public var enableSendToIntermediaryMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableSendToManage")
        public var enableSendToManage: String?
        @Named("enableSendToManageMetadata")
        public var enableSendToManageMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableSequentialSigningAPI")
        public var enableSequentialSigningApi: String?
        @Named("enableSequentialSigningAPIMetadata")
        public var enableSequentialSigningApiMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableSequentialSigningUI")
        public var enableSequentialSigningUi: String?
        @Named("enableSequentialSigningUIMetadata")
        public var enableSequentialSigningUiMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableSignerAttachments")
        public var enableSignerAttachments: String?
        @Named("enableSignerAttachmentsMetadata")
        public var enableSignerAttachmentsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableSigningAIFeaturesPlan")
        public var enableSigningAiFeaturesPlan: String?
        @Named("enableSigningAIFeaturesPlanMetadata")
        public var enableSigningAiFeaturesPlanMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableSigningExtensionComments")
        public var enableSigningExtensionComments: String?
        @Named("enableSigningExtensionCommentsMetadata")
        public var enableSigningExtensionCommentsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableSigningExtensionConversations")
        public var enableSigningExtensionConversations: String?
        @Named("enableSigningExtensionConversationsMetadata")
        public var enableSigningExtensionConversationsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableSigningGroupContinuePageSetting")
        public var enableSigningGroupContinuePageSetting: String?
        @Named("enableSigningGroupContinuePageSettingMetadata")
        public var enableSigningGroupContinuePageSettingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableSigningOrderSettingsForAccount")
        public var enableSigningOrderSettingsForAccount: String?
        @Named("enableSigningOrderSettingsForAccountMetadata")
        public var enableSigningOrderSettingsForAccountMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableSignOnPaper")
        public var enableSignOnPaper: String?
        @Named("enableSignOnPaperMetadata")
        public var enableSignOnPaperMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableSignOnPaperOverride")
        public var enableSignOnPaperOverride: String?
        @Named("enableSignOnPaperOverrideMetadata")
        public var enableSignOnPaperOverrideMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableSignWithNotary")
        public var enableSignWithNotary: String?
        @Named("enableSignWithNotaryMetadata")
        public var enableSignWithNotaryMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableSmartContracts")
        public var enableSmartContracts: String?
        @Named("enableSmartContractsMetadata")
        public var enableSmartContractsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableSMSAuthentication")
        public var enableSmsAuthentication: String?
        @Named("enableSMSAuthenticationMetadata")
        public var enableSmsAuthenticationMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableSMSDeliveryAdditionalNotification")
        public var enableSmsDeliveryAdditionalNotification: String?
        @Named("enableSMSDeliveryAdditionalNotificationMetadata")
        public var enableSmsDeliveryAdditionalNotificationMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableSMSDeliveryPrimary")
        public var enableSmsDeliveryPrimary: String?
        @Named("enableSocialIdLogin")
        public var enableSocialIdLogin: String?
        @Named("enableSocialIdLoginMetadata")
        public var enableSocialIdLoginMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableStrikeThrough")
        public var enableStrikeThrough: String?
        @Named("enableStrikeThroughMetadata")
        public var enableStrikeThroughMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableTickets")
        public var enableTickets: String?
        @Named("enableTicketsMetaData")
        public var enableTicketsMetaData: Docusign.Esignature.SettingsMetadata?
        @Named("enableTransactionPoint")
        public var enableTransactionPoint: String?
        @Named("enableTransactionPointMetadata")
        public var enableTransactionPointMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableUnifiedRepository")
        public var enableUnifiedRepository: String?
        @Named("enableUnifiedRepositoryMetadata")
        public var enableUnifiedRepositoryMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableVaulting")
        public var enableVaulting: String?
        @Named("enableVaultingMetadata")
        public var enableVaultingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableWebFormsRuntimeAPIs")
        public var enableWebFormsRuntimeApis: String?
        @Named("enableWebFormsRuntimeAPIsMetadata")
        public var enableWebFormsRuntimeApisMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableWebFormsSeparateUserPermissions")
        public var enableWebFormsSeparateUserPermissions: String?
        @Named("enableWebFormsSeparateUserPermissionsMetadata")
        public var enableWebFormsSeparateUserPermissionsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableWitnessing")
        public var enableWitnessing: String?
        @Named("enableWitnessingMetadata")
        public var enableWitnessingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableWorkdayFinancialsExtension")
        public var enableWorkdayFinancialsExtension: String?
        @Named("enableWorkdayFinancialsExtensionMetaData")
        public var enableWorkdayFinancialsExtensionMetaData: Docusign.Esignature.SettingsMetadata?
        @Named("enableWorkdayHRApp")
        public var enableWorkdayHrApp: String?
        @Named("enableWorkdayHRAppMetadata")
        public var enableWorkdayHrAppMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enforceTemplateNameUniqueness")
        public var enforceTemplateNameUniqueness: String?
        @Named("enforceTemplateNameUniquenessMetadata")
        public var enforceTemplateNameUniquenessMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enforceTlsEmails")
        public var enforceTlsEmails: String?
        @Named("enforceTlsEmailsMetadata")
        public var enforceTlsEmailsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("envelopeIntegrationAllowed")
        public var envelopeIntegrationAllowed: String?
        @Named("envelopeIntegrationAllowedMetadata")
        public var envelopeIntegrationAllowedMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("envelopeIntegrationEnabled")
        public var envelopeIntegrationEnabled: String?
        @Named("envelopeIntegrationEnabledMetadata")
        public var envelopeIntegrationEnabledMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("EnvelopeLimitsTotalDocumentSizeAllowedInMB")
        public var envelopeLimitsTotalDocumentSizeAllowedInMb: String?
        @Named("EnvelopeLimitsTotalDocumentSizeAllowedInMBEnabled")
        public var envelopeLimitsTotalDocumentSizeAllowedInMbEnabled: String?
        @Named("EnvelopeLimitsTotalDocumentSizeAllowedInMBEnabledMetadata")
        public var envelopeLimitsTotalDocumentSizeAllowedInMbEnabledMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("EnvelopeLimitsTotalDocumentSizeAllowedInMBMetadata")
        public var envelopeLimitsTotalDocumentSizeAllowedInMbMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("envelopeSearchMode")
        public var envelopeSearchMode: String?
        @Named("envelopeSearchModeMetadata")
        public var envelopeSearchModeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("envelopeStampingDefaultValue")
        public var envelopeStampingDefaultValue: String?
        @Named("envelopeStampingDefaultValueMetadata")
        public var envelopeStampingDefaultValueMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("exitPrompt")
        public var exitPrompt: String?
        @Named("exitPromptMetadata")
        public var exitPromptMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("expressSend")
        public var expressSend: String?
        @Named("expressSendAllowTabs")
        public var expressSendAllowTabs: String?
        @Named("expressSendAllowTabsMetadata")
        public var expressSendAllowTabsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("expressSendMetadata")
        public var expressSendMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("externalDocumentSources")
        public var externalDocumentSources: Docusign.Esignature.ExternalDocumentSources?
        @Named("externalSignaturePadType")
        public var externalSignaturePadType: String?
        @Named("externalSignaturePadTypeMetadata")
        public var externalSignaturePadTypeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("faxOutEnabled")
        public var faxOutEnabled: String?
        @Named("faxOutEnabledMetadata")
        public var faxOutEnabledMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("finishReminder")
        public var finishReminder: String?
        @Named("finishReminderMetadata")
        public var finishReminderMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("forbidAddingUserStamps")
        public var forbidAddingUserStamps: String?
        @Named("forbidAddingUserStampsMetadata")
        public var forbidAddingUserStampsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("guidedFormsHtmlAllowed")
        public var guidedFormsHtmlAllowed: String?
        @Named("guidedFormsHtmlAllowedMetadata")
        public var guidedFormsHtmlAllowedMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("guidedFormsHtmlConversionPolicy")
        public var guidedFormsHtmlConversionPolicy: String?
        @Named("guidedFormsHtmlConversionPolicyMetadata")
        public var guidedFormsHtmlConversionPolicyMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("hasRecipientConnectClaimedDomain")
        public var hasRecipientConnectClaimedDomain: String?
        @Named("hideAccountAddressInCoC")
        public var hideAccountAddressInCoC: String?
        @Named("hideAccountAddressInCoCMetadata")
        public var hideAccountAddressInCoCMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("hidePricing")
        public var hidePricing: String?
        @Named("hidePricingMetadata")
        public var hidePricingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("idCheckConfigurations")
        public var idCheckConfigurations: [Docusign.Esignature.IdCheckConfiguration]?
        @Named("idCheckExpire")
        public var idCheckExpire: String?
        @Named("idCheckExpireDays")
        public var idCheckExpireDays: String?
        @Named("idCheckExpireDaysMetadata")
        public var idCheckExpireDaysMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("idCheckExpireMetadata")
        public var idCheckExpireMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("idCheckExpireMinutes")
        public var idCheckExpireMinutes: String?
        @Named("idCheckExpireMinutesMetadata")
        public var idCheckExpireMinutesMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("idCheckRequired")
        public var idCheckRequired: String?
        @Named("idCheckRequiredMetadata")
        public var idCheckRequiredMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("identityVerification")
        public var identityVerification: [Docusign.Esignature.AccountIdentityVerificationWorkflow]?
        @Named("identityVerificationMetadata")
        public var identityVerificationMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("idfxKBAAuthenticationOverride")
        public var idfxKbaAuthenticationOverride: String?
        @Named("idfxKBAAuthenticationOverrideMetadata")
        public var idfxKbaAuthenticationOverrideMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("idfxPhoneAuthenticationOverride")
        public var idfxPhoneAuthenticationOverride: String?
        @Named("idfxPhoneAuthenticationOverrideMetadata")
        public var idfxPhoneAuthenticationOverrideMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("ignoreErrorIfAnchorTabNotFound")
        public var ignoreErrorIfAnchorTabNotFound: String?
        @Named("ignoreErrorIfAnchorTabNotFoundMetadataEnabled")
        public var ignoreErrorIfAnchorTabNotFoundMetadataEnabled: Docusign.Esignature.SettingsMetadata?
        @Named("inPersonIDCheckQuestion")
        public var inPersonIdCheckQuestion: String?
        @Named("inPersonIDCheckQuestionMetadata")
        public var inPersonIdCheckQuestionMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("inPersonSigningEnabled")
        public var inPersonSigningEnabled: String?
        @Named("inPersonSigningEnabledMetadata")
        public var inPersonSigningEnabledMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("inSessionEnabled")
        public var inSessionEnabled: String?
        @Named("inSessionEnabledMetadata")
        public var inSessionEnabledMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("inSessionSuppressEmails")
        public var inSessionSuppressEmails: String?
        @Named("inSessionSuppressEmailsMetadata")
        public var inSessionSuppressEmailsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("isConnectDocumentFieldsEnabled")
        public var isConnectDocumentFieldsEnabled: String?
        @Named("isvEmbed")
        public var isvEmbed: String?
        @Named("isvEmbedMetaData")
        public var isvEmbedMetaData: Docusign.Esignature.SettingsMetadata?
        @Named("isvOemEmbed")
        public var isvOemEmbed: String?
        @Named("isvOemEmbedMetaData")
        public var isvOemEmbedMetaData: Docusign.Esignature.SettingsMetadata?
        @Named("linkedExternalPrimaryAccounts")
        public var linkedExternalPrimaryAccounts: [Docusign.Esignature.LinkedExternalPrimaryAccount]?
        @Named("maestroPlanLevels")
        public var maestroPlanLevels: String?
        @Named("maestroPlanLevelsMetadata")
        public var maestroPlanLevelsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("maximumSigningGroups")
        public var maximumSigningGroups: String?
        @Named("maximumSigningGroupsMetadata")
        public var maximumSigningGroupsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("maximumUsersPerSigningGroup")
        public var maximumUsersPerSigningGroup: String?
        @Named("maximumUsersPerSigningGroupMetadata")
        public var maximumUsersPerSigningGroupMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("maxNumberOfCustomStamps")
        public var maxNumberOfCustomStamps: String?
        @Named("mergeMixedModeResults")
        public var mergeMixedModeResults: String?
        @Named("mergeMixedModeResultsMetadata")
        public var mergeMixedModeResultsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("mobileSessionTimeout")
        public var mobileSessionTimeout: String?
        @Named("mobileSessionTimeoutMetadata")
        public var mobileSessionTimeoutMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("numberOfActiveCustomStamps")
        public var numberOfActiveCustomStamps: String?
        @Named("optInMobileSigningV02")
        public var optInMobileSigningV02: String?
        @Named("optInMobileSigningV02Metadata")
        public var optInMobileSigningV02Metadata: Docusign.Esignature.SettingsMetadata?
        @Named("optInUniversalSignatures")
        public var optInUniversalSignatures: String?
        @Named("optOutAutoNavTextAndTabColorUpdates")
        public var optOutAutoNavTextAndTabColorUpdates: String?
        @Named("optOutAutoNavTextAndTabColorUpdatesMetadata")
        public var optOutAutoNavTextAndTabColorUpdatesMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("optOutNewPlatformSeal")
        public var optOutNewPlatformSeal: String?
        @Named("optOutNewPlatformSealPlatformMetadata")
        public var optOutNewPlatformSealPlatformMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("originalAccountSite")
        public var originalAccountSite: String?
        @Named("participantCopyOptOut")
        public var participantCopyOptOut: String?
        @Named("participantCopyOptOutMetadata")
        public var participantCopyOptOutMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("pdfMaxChunkedUploadPartSize")
        public var pdfMaxChunkedUploadPartSize: String?
        @Named("pdfMaxChunkedUploadPartSizeMetadata")
        public var pdfMaxChunkedUploadPartSizeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("pdfMaxChunkedUploadTotalSize")
        public var pdfMaxChunkedUploadTotalSize: String?
        @Named("pdfMaxChunkedUploadTotalSizeMetadata")
        public var pdfMaxChunkedUploadTotalSizeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("pdfMaxIndividualUploadSize")
        public var pdfMaxIndividualUploadSize: String?
        @Named("pdfMaxIndividualUploadSizeMetadata")
        public var pdfMaxIndividualUploadSizeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("phoneAuthRecipientMayProvidePhoneNumber")
        public var phoneAuthRecipientMayProvidePhoneNumber: String?
        @Named("phoneAuthRecipientMayProvidePhoneNumberMetadata")
        public var phoneAuthRecipientMayProvidePhoneNumberMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("pkiSignDownloadedPDFDocs")
        public var pkiSignDownloadedPdfDocs: String?
        @Named("pkiSignDownloadedPDFDocsMetadata")
        public var pkiSignDownloadedPdfDocsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("readOnlyMode")
        public var readOnlyMode: String?
        @Named("readOnlyModeMetadata")
        public var readOnlyModeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("recipientsCanSignOffline")
        public var recipientsCanSignOffline: String?
        @Named("recipientsCanSignOfflineMetadata")
        public var recipientsCanSignOfflineMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("recipientSigningAutoNavigationControl")
        public var recipientSigningAutoNavigationControl: String?
        @Named("recipientSigningAutoNavigationControlMetadata")
        public var recipientSigningAutoNavigationControlMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("recycleBinEnvelopeRetention")
        public var recycleBinEnvelopeRetention: String?
        @Named("recycleBinEnvelopeRetentionMetadata")
        public var recycleBinEnvelopeRetentionMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("require21CFRpt11Compliance")
        public var require21CfRpt11Compliance: String?
        @Named("require21CFRpt11ComplianceMetadata")
        public var require21CfRpt11ComplianceMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("requireDeclineReason")
        public var requireDeclineReason: String?
        @Named("requireDeclineReasonMetadata")
        public var requireDeclineReasonMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("requireExternalUserManagement")
        public var requireExternalUserManagement: String?
        @Named("requireExternalUserManagementMetadata")
        public var requireExternalUserManagementMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("requireSignerCertificateType")
        public var requireSignerCertificateType: String?
        @Named("requireSignerCertificateTypeMetadata")
        public var requireSignerCertificateTypeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("rsaVeridAccountName")
        public var rsaVeridAccountName: String?
        @Named("rsaVeridPassword")
        public var rsaVeridPassword: String?
        @Named("rsaVeridRuleset")
        public var rsaVeridRuleset: String?
        @Named("rsaVeridUserId")
        public var rsaVeridUserId: String?
        @Named("selfSignedRecipientEmailDocument")
        public var selfSignedRecipientEmailDocument: String?
        @Named("selfSignedRecipientEmailDocumentMetadata")
        public var selfSignedRecipientEmailDocumentMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("selfSignedRecipientEmailDocumentUserOverride")
        public var selfSignedRecipientEmailDocumentUserOverride: String?
        @Named("selfSignedRecipientEmailDocumentUserOverrideMetadata")
        public var selfSignedRecipientEmailDocumentUserOverrideMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("senderCanSignInEachLocation")
        public var senderCanSignInEachLocation: String?
        @Named("senderCanSignInEachLocationMetadata")
        public var senderCanSignInEachLocationMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("senderMustAuthenticateSigning")
        public var senderMustAuthenticateSigning: String?
        @Named("senderMustAuthenticateSigningMetadata")
        public var senderMustAuthenticateSigningMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("sendingTagsFontColor")
        public var sendingTagsFontColor: String?
        @Named("sendingTagsFontColorMetadata")
        public var sendingTagsFontColorMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("sendingTagsFontName")
        public var sendingTagsFontName: String?
        @Named("sendingTagsFontNameMetadata")
        public var sendingTagsFontNameMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("sendingTagsFontSize")
        public var sendingTagsFontSize: String?
        @Named("sendingTagsFontSizeMetadata")
        public var sendingTagsFontSizeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("sendLockoutRecipientNotification")
        public var sendLockoutRecipientNotification: String?
        @Named("sendLockoutRecipientNotificationMetadata")
        public var sendLockoutRecipientNotificationMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("sendToCertifiedDeliveryEnabled")
        public var sendToCertifiedDeliveryEnabled: String?
        @Named("sendToCertifiedDeliveryEnabledMetadata")
        public var sendToCertifiedDeliveryEnabledMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("sessionTimeout")
        public var sessionTimeout: String?
        @Named("sessionTimeoutMetadata")
        public var sessionTimeoutMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("setRecipEmailLang")
        public var setRecipEmailLang: String?
        @Named("setRecipEmailLangMetadata")
        public var setRecipEmailLangMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("setRecipSignLang")
        public var setRecipSignLang: String?
        @Named("setRecipSignLangMetadata")
        public var setRecipSignLangMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("sharedTemplateFolders")
        public var sharedTemplateFolders: String?
        @Named("sharedTemplateFoldersMetadata")
        public var sharedTemplateFoldersMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("showCompleteDialogInEmbeddedSession")
        public var showCompleteDialogInEmbeddedSession: String?
        @Named("showCompleteDialogInEmbeddedSessionMetadata")
        public var showCompleteDialogInEmbeddedSessionMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("showConditionalRoutingOnSend")
        public var showConditionalRoutingOnSend: String?
        @Named("showConditionalRoutingOnSendMetadata")
        public var showConditionalRoutingOnSendMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("showInitialConditionalFields")
        public var showInitialConditionalFields: String?
        @Named("showInitialConditionalFieldsMetadata")
        public var showInitialConditionalFieldsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("showLocalizedWatermarks")
        public var showLocalizedWatermarks: String?
        @Named("showLocalizedWatermarksMetadata")
        public var showLocalizedWatermarksMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("showMaskedFieldsWhenDownloadingDocumentAsSender")
        public var showMaskedFieldsWhenDownloadingDocumentAsSender: String?
        @Named("showMaskedFieldsWhenDownloadingDocumentAsSenderMetadata")
        public var showMaskedFieldsWhenDownloadingDocumentAsSenderMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("showTutorials")
        public var showTutorials: String?
        @Named("showTutorialsMetadata")
        public var showTutorialsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("signatureProviders")
        public var signatureProviders: [String]?
        @Named("signatureProvidersMetadata")
        public var signatureProvidersMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("signDateFormat")
        public var signDateFormat: String?
        @Named("signDateFormatMetadata")
        public var signDateFormatMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("signDateTimeAccountLanguageOverride")
        public var signDateTimeAccountLanguageOverride: String?
        @Named("signDateTimeAccountLanguageOverrideMetadata")
        public var signDateTimeAccountLanguageOverrideMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("signDateTimeAccountTimezoneOverride")
        public var signDateTimeAccountTimezoneOverride: String?
        @Named("signDateTimeAccountTimezoneOverrideMetadata")
        public var signDateTimeAccountTimezoneOverrideMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("signerAttachCertificateToEnvelopePDF")
        public var signerAttachCertificateToEnvelopePdf: String?
        @Named("signerAttachCertificateToEnvelopePDFMetadata")
        public var signerAttachCertificateToEnvelopePdfMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("signerAttachConcat")
        public var signerAttachConcat: String?
        @Named("signerAttachConcatMetadata")
        public var signerAttachConcatMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("signerCanCreateAccount")
        public var signerCanCreateAccount: String?
        @Named("signerCanCreateAccountMetadata")
        public var signerCanCreateAccountMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("signerCanSignOnMobile")
        public var signerCanSignOnMobile: String?
        @Named("signerCanSignOnMobileMetadata")
        public var signerCanSignOnMobileMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("signerInSessionUseEnvelopeCompleteEmail")
        public var signerInSessionUseEnvelopeCompleteEmail: String?
        @Named("signerInSessionUseEnvelopeCompleteEmailMetadata")
        public var signerInSessionUseEnvelopeCompleteEmailMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("signerLoginRequirements")
        public var signerLoginRequirements: String?
        @Named("signerLoginRequirementsMetadata")
        public var signerLoginRequirementsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("signerMustHaveAccount")
        public var signerMustHaveAccount: String?
        @Named("signerMustHaveAccountMetadata")
        public var signerMustHaveAccountMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("signerMustLoginToSign")
        public var signerMustLoginToSign: String?
        @Named("signerMustLoginToSignMetadata")
        public var signerMustLoginToSignMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("signerShowSecureFieldInitialValues")
        public var signerShowSecureFieldInitialValues: String?
        @Named("signerShowSecureFieldInitialValuesMetadata")
        public var signerShowSecureFieldInitialValuesMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("signingSessionTimeout")
        public var signingSessionTimeout: String?
        @Named("signingSessionTimeoutMetadata")
        public var signingSessionTimeoutMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("signingUiVersion")
        public var signingUiVersion: String?
        @Named("signingUiVersionMetadata")
        public var signingUiVersionMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("signTimeFormat")
        public var signTimeFormat: String?
        @Named("signTimeFormatMetadata")
        public var signTimeFormatMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("signTimeShowAmPm")
        public var signTimeShowAmPm: String?
        @Named("signTimeShowAmPmMetadata")
        public var signTimeShowAmPmMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("simplifiedSendingEnabled")
        public var simplifiedSendingEnabled: String?
        @Named("simplifiedSendingEnabledMetadata")
        public var simplifiedSendingEnabledMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("singleSignOnEnabled")
        public var singleSignOnEnabled: String?
        @Named("singleSignOnEnabledMetadata")
        public var singleSignOnEnabledMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("skipAuthCompletedEnvelopes")
        public var skipAuthCompletedEnvelopes: String?
        @Named("skipAuthCompletedEnvelopesMetadata")
        public var skipAuthCompletedEnvelopesMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("socialIdRecipAuth")
        public var socialIdRecipAuth: String?
        @Named("socialIdRecipAuthMetadata")
        public var socialIdRecipAuthMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("specifyDocumentVisibility")
        public var specifyDocumentVisibility: String?
        @Named("specifyDocumentVisibilityMetadata")
        public var specifyDocumentVisibilityMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("startInAdvancedCorrect")
        public var startInAdvancedCorrect: String?
        @Named("startInAdvancedCorrectMetadata")
        public var startInAdvancedCorrectMetadata: Docusign.Esignature.SettingsMetadata?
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
        @Named("suppressCertificateEnforcement")
        public var suppressCertificateEnforcement: String?
        @Named("suppressCertificateEnforcementMetadata")
        public var suppressCertificateEnforcementMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("tabAccountSettings")
        public var tabAccountSettings: Docusign.Esignature.Indirect<Docusign.Esignature.TabAccountSettings>?
        @Named("timezoneOffsetAPI")
        public var timezoneOffsetApi: String?
        @Named("timezoneOffsetAPIMetadata")
        public var timezoneOffsetApiMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("timezoneOffsetUI")
        public var timezoneOffsetUi: String?
        @Named("timezoneOffsetUIMetadata")
        public var timezoneOffsetUiMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("universalSignatureOptIn")
        public var universalSignatureOptIn: String?
        @Named("universalSignatureSkipPlatformSignature")
        public var universalSignatureSkipPlatformSignature: String?
        @Named("universalSignatureSkipPlatformSignatureMetadata")
        public var universalSignatureSkipPlatformSignatureMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("useAccountLevelEmail")
        public var useAccountLevelEmail: String?
        @Named("useAccountLevelEmailMetadata")
        public var useAccountLevelEmailMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("useConsumerDisclosure")
        public var useConsumerDisclosure: String?
        @Named("useConsumerDisclosureMetadata")
        public var useConsumerDisclosureMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("useConsumerDisclosureWithinAccount")
        public var useConsumerDisclosureWithinAccount: String?
        @Named("useConsumerDisclosureWithinAccountMetadata")
        public var useConsumerDisclosureWithinAccountMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("useDerivedKeys")
        public var useDerivedKeys: String?
        @Named("useDerivedKeysMetadata")
        public var useDerivedKeysMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("useDocuSignExpressSignerCertificate")
        public var useDocuSignExpressSignerCertificate: String?
        @Named("useDocuSignExpressSignerCertificateMetadata")
        public var useDocuSignExpressSignerCertificateMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("useEnvelopeSearchMixedMode")
        public var useEnvelopeSearchMixedMode: String?
        @Named("useEnvelopeSearchMixedModeMetadata")
        public var useEnvelopeSearchMixedModeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("useMultiAppGroupsData")
        public var useMultiAppGroupsData: String?
        @Named("useMultiAppGroupsDataMetadata")
        public var useMultiAppGroupsDataMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("useNewBlobForPdf")
        public var useNewBlobForPdf: String?
        @Named("useNewBlobForPdfMetadata")
        public var useNewBlobForPdfMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("useNewEnvelopeSearch")
        public var useNewEnvelopeSearch: String?
        @Named("useNewEnvelopeSearchMetadata")
        public var useNewEnvelopeSearchMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("useNewEnvelopeSearchOnlyWhenSearchingAfterDate")
        public var useNewEnvelopeSearchOnlyWhenSearchingAfterDate: String?
        @Named("useNewEnvelopeSearchOnlyWhenSearchingAfterDateMetadata")
        public var useNewEnvelopeSearchOnlyWhenSearchingAfterDateMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("useNewEnvelopeSearchOnlyWithSearchTerm")
        public var useNewEnvelopeSearchOnlyWithSearchTerm: String?
        @Named("useNewEnvelopeSearchOnlyWithSearchTermMetadata")
        public var useNewEnvelopeSearchOnlyWithSearchTermMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("useSAFESignerCertificates")
        public var useSafeSignerCertificates: String?
        @Named("useSAFESignerCertificatesMetadata")
        public var useSafeSignerCertificatesMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("usesAPI")
        public var usesApi: String?
        @Named("usesAPIMetadata")
        public var usesApiMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("useSignatureProviderPlatform")
        public var useSignatureProviderPlatform: String?
        @Named("useSignatureProviderPlatformMetadata")
        public var useSignatureProviderPlatformMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("useSmartContractsV1")
        public var useSmartContractsV1: String?
        @Named("validationsAllowed")
        public var validationsAllowed: String?
        @Named("validationsAllowedMetadata")
        public var validationsAllowedMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("validationsBrand")
        public var validationsBrand: String?
        @Named("validationsBrandMetadata")
        public var validationsBrandMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("validationsCadence")
        public var validationsCadence: String?
        @Named("validationsCadenceMetadata")
        public var validationsCadenceMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("validationsEnabled")
        public var validationsEnabled: String?
        @Named("validationsEnabledMetadata")
        public var validationsEnabledMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("validationsReport")
        public var validationsReport: String?
        @Named("validationsReportMetadata")
        public var validationsReportMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("waterMarkEnabled")
        public var waterMarkEnabled: String?
        @Named("waterMarkEnabledMetadata")
        public var waterMarkEnabledMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("writeReminderToEnvelopeHistory")
        public var writeReminderToEnvelopeHistory: String?
        @Named("writeReminderToEnvelopeHistoryMetadata")
        public var writeReminderToEnvelopeHistoryMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("wurflMinAllowableScreenSize")
        public var wurflMinAllowableScreenSize: String?
        @Named("wurflMinAllowableScreenSizeMetadata")
        public var wurflMinAllowableScreenSizeMetadata: Docusign.Esignature.SettingsMetadata?

        @inline(never)
        public init(
            accessCodeFormat: Docusign.Esignature.AccessCodeFormat? = nil,
            accountDateTimeFormat: String? = nil,
            accountDateTimeFormatMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            accountDefaultLanguage: String? = nil,
            accountDefaultLanguageMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            accountName: String? = nil,
            accountNameMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            accountNotification: Docusign.Esignature.AccountNotification? = nil,
            accountUiSettings: Docusign.Esignature.AccountUISettings? = nil,
            additionalSettings: [Docusign.Esignature.AdditionalSetting]? = nil,
            adoptSigConfig: String? = nil,
            adoptSigConfigMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            advancedCorrect: String? = nil,
            advancedCorrectMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            advancedSearchEnableTabField: String? = nil,
            advancedSearchEnableTabFieldMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            advancedSearchEnableTemplateIdField: String? = nil,
            advancedSearchEnableTemplateIdFieldMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            advancedSearchEnableTemplateNameField: String? = nil,
            advancedSearchEnableTemplateNameFieldMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            aiAssistedWebFormCreationLevel: String? = nil,
            aiAssistedWebFormCreationLevelMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowAccessCodeFormat: String? = nil,
            allowAccessCodeFormatMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowAccountManagementGranular: String? = nil,
            allowAccountManagementGranularMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowAccountMemberNameChange: String? = nil,
            allowAccountMemberNameChangeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowAce: String? = nil,
            allowAceMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowAdvancedRecipientRoutingConditional: String? = nil,
            allowAdvancedRecipientRoutingConditionalMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowAgentNameEmailEdit: String? = nil,
            allowAgentNameEmailEditMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowAgreementActions: String? = nil,
            allowAgreementActionsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowAgreementOrchestrations: String? = nil,
            allowAgreementOrchestrationsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowAutoNavSettings: String? = nil,
            allowAutoNavSettingsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowAutoTagging: String? = nil,
            allowAutoTaggingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowBulkSend: String? = nil,
            allowBulkSendMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowByoidv: String? = nil,
            allowByoidvMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowCdWithdraw: String? = nil,
            allowCdWithdrawMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowConnectAgreementUi: String? = nil,
            allowConnectAgreementUiMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowConnectAuthoritativeCopyReadyEventUi: String? = nil,
            allowConnectEnvelopeReminderSentEventUi: String? = nil,
            allowConnectEnvelopeRemovedEvent: String? = nil,
            allowConnectExtensionUi: String? = nil,
            allowConnectHttpListenerConfigs: String? = nil,
            allowConnectIdentityVerificationUi: String? = nil,
            allowConnectOAuthUi: String? = nil,
            allowConnectSendFinishLater: String? = nil,
            allowConnectSendFinishLaterMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowConnectUnifiedPayloadUi: String? = nil,
            allowConnectWorkspaceUploadRequestUi: String? = nil,
            allowConsumerDisclosureOverride: String? = nil,
            allowConsumerDisclosureOverrideMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowDataDownload: String? = nil,
            allowDataDownloadMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowDelayedRouting: String? = nil,
            allowDelayedRoutingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowDelegatedSigning: String? = nil,
            allowDelegatedSigningMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowDocGenDocuments: String? = nil,
            allowDocGenDocumentsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowDocumentDisclosures: String? = nil,
            allowDocumentDisclosuresMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowDocumentsOnSignedEnvelopes: String? = nil,
            allowDocumentsOnSignedEnvelopesMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowDocumentVisibility: String? = nil,
            allowDocumentVisibilityMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowEditingEnvelopesOnBehalfOfOthers: String? = nil,
            allowEditingEnvelopesOnBehalfOfOthersMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowEHankoStamps: String? = nil,
            allowEHankoStampsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowENoteEOriginal: String? = nil,
            allowENoteEOriginalMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowEnvelopeCorrect: String? = nil,
            allowEnvelopeCorrectMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowEnvelopeCustodyTransfer: String? = nil,
            allowEnvelopeCustodyTransferMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowEnvelopeCustomFields: String? = nil,
            allowEnvelopeCustomFieldsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowEnvelopePublishReporting: String? = nil,
            allowEnvelopePublishReportingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowEnvelopeReporting: String? = nil,
            allowEnvelopeReportingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowExpression: String? = nil,
            allowExpressionMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowExpressSignerCertificate: String? = nil,
            allowExpressSignerCertificateMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowExtendedSendingResourceFile: String? = nil,
            allowExtendedSendingResourceFileMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowExternalLinkedAccounts: String? = nil,
            allowExternalLinkedAccountsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowExternalSignaturePad: String? = nil,
            allowExternalSignaturePadMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowFedRampIdvLevel1: String? = nil,
            allowFedRampIdvLevel1Metadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowFedRampIdvLevel2: String? = nil,
            allowFedRampIdvLevel2Metadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowIdvForEuQualifiedSignatures: String? = nil,
            allowIdvForEuQualifiedSignaturesMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowIdvLevel1: String? = nil,
            allowIdvLevel1Metadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowIdvLevel1Trial: String? = nil,
            allowIdvLevel1TrialMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowIdvLevel2: String? = nil,
            allowIdvLevel2Metadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowIdvLevel3: String? = nil,
            allowIdvLevel3Metadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowIdvPlatform: String? = nil,
            allowIdvPlatformMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowIdvRiskAssessment: String? = nil,
            allowIdvRiskAssessmentMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowInPerson: String? = nil,
            allowInPersonElectronicNotary: String? = nil,
            allowInPersonElectronicNotaryMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowInPersonMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowManagedStamps: String? = nil,
            allowManagedStampsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowManagingEnvelopesOnBehalfOfOthers: String? = nil,
            allowManagingEnvelopesOnBehalfOfOthersMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowMarkup: String? = nil,
            allowMarkupMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowMemberTimeZone: String? = nil,
            allowMemberTimeZoneMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowMergeFields: String? = nil,
            allowMergeFieldsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowMultipleBrandProfiles: String? = nil,
            allowMultipleBrandProfilesMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowMultipleSignerAttachments: String? = nil,
            allowMultipleSignerAttachmentsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowNonUsPhoneAuth: String? = nil,
            allowNonUsPhoneAuthMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowOcrOfEnvelopeDocuments: String? = nil,
            allowOcrOfEnvelopeDocumentsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowOfflineSigning: String? = nil,
            allowOfflineSigningMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowOnlyStandaloneWebForms: String? = nil,
            allowOnlyStandaloneWebFormsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowOpenTrustSignerCertificate: String? = nil,
            allowOpenTrustSignerCertificateMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowOrganizationBranding: String? = nil,
            allowOrganizationBrandingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowOrganizationDocusignMonitor: String? = nil,
            allowOrganizationDocusignMonitorFree: String? = nil,
            allowOrganizationDocusignMonitorFreeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowOrganizationDocusignMonitorMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowOrganizationDomainUserManagement: String? = nil,
            allowOrganizationDomainUserManagementMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowOrganizations: String? = nil,
            allowOrganizationsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowOrganizationSsoManagement: String? = nil,
            allowOrganizationSsoManagementMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowOrganizationToUseInPersonElectronicNotary: String? = nil,
            allowOrganizationToUseInPersonElectronicNotaryMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowOrganizationToUseRemoteNotary: String? = nil,
            allowOrganizationToUseRemoteNotaryMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowOrganizationToUseThirdPartyElectronicNotary: String? = nil,
            allowOrganizationToUseThirdPartyElectronicNotaryMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowParticipantRecipientType: String? = nil,
            allowParticipantRecipientTypeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowPaymentProcessing: String? = nil,
            allowPaymentProcessingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowPendingDestinationUrlEdition: String? = nil,
            allowPendingDestinationUrlEditionMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowPerformanceAnalytics: String? = nil,
            allowPerformanceAnalyticsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowPhoneAuthentication: String? = nil,
            allowPhoneAuthenticationMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowPhoneAuthOverride: String? = nil,
            allowPhoneAuthOverrideMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowPrivateSigningGroups: String? = nil,
            allowPrivateSigningGroupsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowRecipientConnect: String? = nil,
            allowRecipientConnectMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowReminders: String? = nil,
            allowRemindersMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowRemoteNotary: String? = nil,
            allowRemoteNotaryMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowResourceFileBranding: String? = nil,
            allowResourceFileBrandingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowSafeBioPharmaSignerCertificate: String? = nil,
            allowSafeBioPharmaSignerCertificateMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowScheduledSending: String? = nil,
            allowScheduledSendingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowSecurityAppliance: String? = nil,
            allowSecurityApplianceMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowSendingEnvelopesOnBehalfOfOthers: String? = nil,
            allowSendingEnvelopesOnBehalfOfOthersMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowSendToCertifiedDelivery: String? = nil,
            allowSendToCertifiedDeliveryMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowSendToIntermediary: String? = nil,
            allowSendToIntermediaryMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowServerTemplates: String? = nil,
            allowServerTemplatesMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowSetEmbeddedRecipientStartUrl: String? = nil,
            allowSetEmbeddedRecipientStartUrlMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowSharedTabs: String? = nil,
            allowSharedTabsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowSignatureStamps: String? = nil,
            allowSignatureStampsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowSignDocumentFromHomePage: String? = nil,
            allowSignDocumentFromHomePageMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowSignerReassign: String? = nil,
            allowSignerReassignMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowSignerReassignOverride: String? = nil,
            allowSignerReassignOverrideMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowSigningExtensions: String? = nil,
            allowSigningExtensionsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowSigningGroups: String? = nil,
            allowSigningGroupsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowSigningInsights: String? = nil,
            allowSigningInsightsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowSigningRadioDeselect: String? = nil,
            allowSigningRadioDeselectMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowSignNow: String? = nil,
            allowSignNowMetadata: String? = nil,
            allowSmsDelivery: String? = nil,
            allowSmsDeliveryMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowSocialIdLogin: String? = nil,
            allowSocialIdLoginMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowSupplementalDocuments: String? = nil,
            allowSupplementalDocumentsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowThirdPartyElectronicNotary: String? = nil,
            allowThirdPartyElectronicNotaryMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowTransactionsWorkspace: String? = nil,
            allowTransactionsWorkspaceMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowTransactionsWorkspaceOriginal: String? = nil,
            allowTransactionsWorkspaceOriginalMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowUsersToAccessDirectory: String? = nil,
            allowUsersToAccessDirectoryMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowValueInsights: String? = nil,
            allowValueInsightsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowWebForms: String? = nil,
            allowWebFormsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowWhatsAppDelivery: String? = nil,
            allowWhatsAppDeliveryMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            anchorPopulationScope: String? = nil,
            anchorPopulationScopeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            anchorTagVersionedPlacementEnabled: String? = nil,
            anchorTagVersionedPlacementMetadataEnabled: Docusign.Esignature.SettingsMetadata? = nil,
            attachCompletedEnvelope: String? = nil,
            attachCompletedEnvelopeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            authenticationCheck: String? = nil,
            authenticationCheckMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            autoNavRule: String? = nil,
            autoNavRuleMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            autoProvisionSignerAccount: String? = nil,
            autoProvisionSignerAccountMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            bccEmailArchive: String? = nil,
            bccEmailArchiveMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            betaSwitchConfiguration: String? = nil,
            betaSwitchConfigurationMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            billingAddress: Docusign.Esignature.AddressInformation? = nil,
            billingAddressMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            bulkSend: String? = nil,
            bulkSendActionResendLimit: String? = nil,
            bulkSendMaxCopiesInBatch: String? = nil,
            bulkSendMaxUnprocessedEnvelopesCount: String? = nil,
            bulkSendMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canSelfBrandSend: String? = nil,
            canSelfBrandSendMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canSelfBrandSign: String? = nil,
            canSelfBrandSignMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canUseSalesforceOAuth: String? = nil,
            canUseSalesforceOAuthMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            captureVoiceRecording: String? = nil,
            captureVoiceRecordingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            cfr21SimplifiedSigningEnabled: String? = nil,
            cfr21SimplifiedSigningEnabledMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            cfrUseWideImage: String? = nil,
            cfrUseWideImageMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            checkForMultipleAdminsOnAccount: String? = nil,
            checkForMultipleAdminsOnAccountMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            chromeSignatureEnabled: String? = nil,
            chromeSignatureEnabledMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            cloudReady: String? = nil,
            commentEmailShowMessageText: String? = nil,
            commentEmailShowMessageTextMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            commentsAllowEnvelopeOverride: String? = nil,
            commentsAllowEnvelopeOverrideMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            conditionalFieldsEnabled: String? = nil,
            conditionalFieldsEnabledMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            consumerDisclosureFrequency: String? = nil,
            consumerDisclosureFrequencyMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            convertPdfFields: String? = nil,
            convertPdfFieldsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            customExtractionPlanLevels: String? = nil,
            customExtractionPlanLevelsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            dataPopulationScope: String? = nil,
            dataPopulationScopeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            defaultSigningResponsiveView: String? = nil,
            defaultSigningResponsiveViewMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            defaultSigningResponsiveViewUseGrade: String? = nil,
            defaultSigningResponsiveViewUseGradeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            defaultToAdvancedEnvelopesFilterForm: String? = nil,
            defaultToAdvancedEnvelopesFilterFormMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            disableAutoTemplateMatching: String? = nil,
            disableAutoTemplateMatchingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            disableLegacyKba: String? = nil,
            disableLegacyKbaMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            disableLegacySharedEnvelopes: String? = nil,
            disableLegacySharedEnvelopesMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            disableMobileApp: String? = nil,
            disableMobileAppMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            disableMobilePushNotifications: String? = nil,
            disableMobilePushNotificationsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            disableMobileSending: String? = nil,
            disableMobileSendingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            disableMultipleSessions: String? = nil,
            disableMultipleSessionsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            disablePurgeNotificationsForSenderMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            disableSignerCertView: String? = nil,
            disableSignerCertViewMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            disableSignerHistoryView: String? = nil,
            disableSignerHistoryViewMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            disableStyleSignature: String? = nil,
            disableStyleSignatureMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            disableUploadSignature: String? = nil,
            disableUploadSignatureMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            disableUserSharing: String? = nil,
            disableUserSharingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            displayBetaSwitch: String? = nil,
            displayBetaSwitchMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            documentConversionRestrictions: String? = nil,
            documentConversionRestrictionsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            documentRetention: String? = nil,
            documentRetentionMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            documentRetentionPurgeTabs: String? = nil,
            documentVisibility: String? = nil,
            documentVisibilityMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            draftEnvelopeRetention: String? = nil,
            draftEnvelopeRetentionMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            dssSign28411EnableLeavePagePromptRadminOption: String? = nil,
            dssSign29182SlideUpBarRadminOption: String? = nil,
            emailTemplateVersion: String? = nil,
            emailTemplateVersionMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableAccessCodeGenerator: String? = nil,
            enableAccessCodeGeneratorMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableAccountWideSearch: String? = nil,
            enableAccountWideSearchMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableAdditionalAdvancedWebFormsFeatures: String? = nil,
            enableAdditionalAdvancedWebFormsFeaturesMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableAdmHealthcare: String? = nil,
            enableAdmHealthcareMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableAdvancedEnvelopesSearch: String? = nil,
            enableAdvancedEnvelopesSearchMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableAdvancedPayments: String? = nil,
            enableAdvancedPaymentsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableAdvancedPowerForms: String? = nil,
            enableAdvancedPowerFormsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableAdvancedSearch: String? = nil,
            enableAdvancedSearchMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableAgreementActionsForClm: String? = nil,
            enableAgreementActionsForClmMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableAgreementActionsForESign: String? = nil,
            enableAgreementActionsForESignMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableAgreementDeskAdvanced: String? = nil,
            enableAgreementDeskAdvancedMetaData: Docusign.Esignature.SettingsMetadata? = nil,
            enableAiAgents: String? = nil,
            enableAiAgentsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableAiContractReview: String? = nil,
            enableAiContractReviewMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableAiSenderMessage: String? = nil,
            enableAiSenderMessageMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableAiSuggestedFields: String? = nil,
            enableAiSuggestedFieldsAutoPlace: String? = nil,
            enableAiSuggestedFieldsAutoPlaceMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableAiSuggestedFieldsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableAutoNav: String? = nil,
            enableAutoNavMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableBatchUpdateEnvelopeTypes: String? = nil,
            enableBatchUpdateEnvelopeTypesMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableBccDummyLink: String? = nil,
            enableBccDummyLinkMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableCacPivSignatureGroup: String? = nil,
            enableCacPivSignatureGroupMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableCalculatedFields: String? = nil,
            enableCalculatedFieldsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableCfrRapidSigningEmbeddedAuth: String? = nil,
            enableCfrRapidSigningEmbeddedAuthMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableClickPlus: String? = nil,
            enableClickPlusConditionalContent: String? = nil,
            enableClickPlusConditionalContentMetaData: Docusign.Esignature.SettingsMetadata? = nil,
            enableClickPlusCustomFields: String? = nil,
            enableClickPlusCustomFieldsMetaData: Docusign.Esignature.SettingsMetadata? = nil,
            enableClickPlusCustomStyle: String? = nil,
            enableClickPlusCustomStyleMetaData: Docusign.Esignature.SettingsMetadata? = nil,
            enableClickPlusDynamicContent: String? = nil,
            enableClickPlusDynamicContentMetaData: Docusign.Esignature.SettingsMetadata? = nil,
            enableClickPlusMetaData: Docusign.Esignature.SettingsMetadata? = nil,
            enableClickwraps: String? = nil,
            enableClickwrapsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableCombinedPdfDownloadForSbs: String? = nil,
            enableCommentsHistoryDownloadInSigning: String? = nil,
            enableCommentsHistoryDownloadInSigningMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableContactSuggestions: String? = nil,
            enableContactSuggestionsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableContentSearch: String? = nil,
            enableContentSearchMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableCoupaCoreExtension: String? = nil,
            enableCoupaCoreExtensionMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableCoupaIamConnector: String? = nil,
            enableCoupaIamConnectorMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableCustomDataVerificationExtensions: String? = nil,
            enableCustomDataVerificationExtensionsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableCustomerSatisfactionMetricTracking: String? = nil,
            enableCustomerSatisfactionMetricTrackingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableDataVerificationExtensions: String? = nil,
            enableDataVerificationExtensionsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableDocumentTemplateLibrary: String? = nil,
            enableDocumentTemplateLibraryMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableDSigEuAdvancedPens: String? = nil,
            enableDSigEuAdvancedPensMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableDSigExpressPens: String? = nil,
            enableDSigExpressPensMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableDSigIdCheckForAesPens: String? = nil,
            enableDSigIdCheckForAesPensMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableDSigIdCheckInPersonForQesPens: String? = nil,
            enableDSigIdCheckInPersonForQesPensMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableDSigIdCheckRemoteForQesPens: String? = nil,
            enableDSigIdCheckRemoteForQesPensMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableDSigIdVerificationPens: String? = nil,
            enableDSigIdVerificationPensMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableDSigIdVerificationPremierPens: String? = nil,
            enableDSigIdVerificationPremierPensMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableDSigPenGroupEuQes: String? = nil,
            enableDSigPenGroupEuQesMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableDSigPlgEuQesPens: String? = nil,
            enableDSigPlgEuQesPensMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableDsPro: String? = nil,
            enableDsProMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableEnforceTlsEmailsSettingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableEnvelopeStampingByAccountAdmin: String? = nil,
            enableEnvelopeStampingByAccountAdminMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableEnvelopeStampingByDsAdmin: String? = nil,
            enableEnvelopeStampingByDsAdminMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableESignApiHourlyLimitManagement: String? = nil,
            enableESignApiHourlyLimitManagementMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableEsignCommunities: String? = nil,
            enableEsignCommunitiesMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableEsignTaskList: String? = nil,
            enableEsignTaskListMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableGenerationWith3PIntegration: String? = nil,
            enableGenerationWith3PIntegrationMetaData: Docusign.Esignature.SettingsMetadata? = nil,
            enableGreenhouseApp: String? = nil,
            enableGreenhouseAppMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableI9OnDemand: String? = nil,
            enableI9OnDemandMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableIamClauseLibrary: String? = nil,
            enableIamClauseLibraryMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableIaMforXEmbeddedUx: String? = nil,
            enableIaMforXEmbeddedUxMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableIdfxAccountlessSmsAuthForPart11: String? = nil,
            enableIdfxAccountlessSmsAuthForPart11Metadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableIdfxIntuitKba: String? = nil,
            enableIdfxIntuitKbaMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableIdfxPhoneAuthentication: String? = nil,
            enableIdfxPhoneAuthenticationMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableIdfxPhoneAuthSignatureAuthStatus: String? = nil,
            enableIdfxPhoneAuthSignatureAuthStatusMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableInboxBrowseViewsPoweredByElasticSearch: String? = nil,
            enableInboxBrowseViewsPoweredByElasticSearchMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableInboxRelevanceSort: String? = nil,
            enableInboxRelevanceSortMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableInBrowserEditor: String? = nil,
            enableInBrowserEditorMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableKeyTermsSuggestionsByDocumentType: String? = nil,
            enableKeyTermsSuggestionsByDocumentTypeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableLargeFileSupport: String? = nil,
            enableLargeFileSupportMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableLegacySharedEnvelopes: String? = nil,
            enableLegacySharedEnvelopesMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableLicenseManagement: String? = nil,
            enableLicenseManagementMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableMicrosoftDynamics365Extension: String? = nil,
            enableMicrosoftDynamics365ExtensionMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableMultiUserRepositoryFeatures: String? = nil,
            enableMultiUserRepositoryFeaturesMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableNavigatorApiDataIn: String? = nil,
            enableNavigatorApiDataInMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableNavigatorApiDataOut: String? = nil,
            enableNavigatorApiDataOutMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableNavigatorApiUtilities: String? = nil,
            enableNavigatorApiUtilitiesMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableNavigatorForHr: String? = nil,
            enableNavigatorForHrMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableNavigatorHierarchyAi: String? = nil,
            enableNavigatorHierarchyAiMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableNavigatorPartialIngestion: String? = nil,
            enableNavigatorPartialIngestionMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableNavigatorTrial: String? = nil,
            enableNavigatorTrialMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableNotaryOnDemandWitness: String? = nil,
            enableNotaryOnDemandWitnessMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableObligationManagement: String? = nil,
            enableObligationManagementMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableParticipantRecipientSettingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enablePaymentProcessing: String? = nil,
            enablePaymentProcessingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enablePdfaConversion: String? = nil,
            enablePdfaConversionMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enablePowerForm: String? = nil,
            enablePowerFormDirect: String? = nil,
            enablePowerFormDirectMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enablePowerFormMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enablePremiumDataVerificationExtensions: String? = nil,
            enablePremiumDataVerificationExtensionsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableRecipientDomainValidation: String? = nil,
            enableRecipientDomainValidationMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableRecipientMayProvidePhoneNumber: String? = nil,
            enableRecipientMayProvidePhoneNumberMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableReportLinks: String? = nil,
            enableReportLinksMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableRequireSignOnPaper: String? = nil,
            enableRequireSignOnPaperMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableReservedDomain: String? = nil,
            enableReservedDomainMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableResponsiveSigning: String? = nil,
            enableResponsiveSigningMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableReviewerEventsSetting: String? = nil,
            enableReviewerEventsSettingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSapAribaExtension: String? = nil,
            enableSapAribaExtensionMetaData: Docusign.Esignature.SettingsMetadata? = nil,
            enableScheduledRelease: String? = nil,
            enableScheduledReleaseMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSearchServiceAzureUri: String? = nil,
            enableSearchServiceAzureUriMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSearchSiteSpecificApi: String? = nil,
            enableSearchSiteSpecificApiMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSendingTagsFontSettings: String? = nil,
            enableSendingTagsFontSettingsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSendToAgent: String? = nil,
            enableSendToAgentMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSendToIntermediary: String? = nil,
            enableSendToIntermediaryMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSendToManage: String? = nil,
            enableSendToManageMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSequentialSigningApi: String? = nil,
            enableSequentialSigningApiMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSequentialSigningUi: String? = nil,
            enableSequentialSigningUiMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSignerAttachments: String? = nil,
            enableSignerAttachmentsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSigningAiFeaturesPlan: String? = nil,
            enableSigningAiFeaturesPlanMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSigningExtensionComments: String? = nil,
            enableSigningExtensionCommentsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSigningExtensionConversations: String? = nil,
            enableSigningExtensionConversationsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSigningGroupContinuePageSetting: String? = nil,
            enableSigningGroupContinuePageSettingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSigningOrderSettingsForAccount: String? = nil,
            enableSigningOrderSettingsForAccountMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSignOnPaper: String? = nil,
            enableSignOnPaperMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSignOnPaperOverride: String? = nil,
            enableSignOnPaperOverrideMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSignWithNotary: String? = nil,
            enableSignWithNotaryMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSmartContracts: String? = nil,
            enableSmartContractsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSmsAuthentication: String? = nil,
            enableSmsAuthenticationMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSmsDeliveryAdditionalNotification: String? = nil,
            enableSmsDeliveryAdditionalNotificationMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSmsDeliveryPrimary: String? = nil,
            enableSocialIdLogin: String? = nil,
            enableSocialIdLoginMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableStrikeThrough: String? = nil,
            enableStrikeThroughMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableTickets: String? = nil,
            enableTicketsMetaData: Docusign.Esignature.SettingsMetadata? = nil,
            enableTransactionPoint: String? = nil,
            enableTransactionPointMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableUnifiedRepository: String? = nil,
            enableUnifiedRepositoryMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableVaulting: String? = nil,
            enableVaultingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableWebFormsRuntimeApis: String? = nil,
            enableWebFormsRuntimeApisMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableWebFormsSeparateUserPermissions: String? = nil,
            enableWebFormsSeparateUserPermissionsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableWitnessing: String? = nil,
            enableWitnessingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableWorkdayFinancialsExtension: String? = nil,
            enableWorkdayFinancialsExtensionMetaData: Docusign.Esignature.SettingsMetadata? = nil,
            enableWorkdayHrApp: String? = nil,
            enableWorkdayHrAppMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enforceTemplateNameUniqueness: String? = nil,
            enforceTemplateNameUniquenessMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enforceTlsEmails: String? = nil,
            enforceTlsEmailsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            envelopeIntegrationAllowed: String? = nil,
            envelopeIntegrationAllowedMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            envelopeIntegrationEnabled: String? = nil,
            envelopeIntegrationEnabledMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            envelopeLimitsTotalDocumentSizeAllowedInMb: String? = nil,
            envelopeLimitsTotalDocumentSizeAllowedInMbEnabled: String? = nil,
            envelopeLimitsTotalDocumentSizeAllowedInMbEnabledMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            envelopeLimitsTotalDocumentSizeAllowedInMbMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            envelopeSearchMode: String? = nil,
            envelopeSearchModeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            envelopeStampingDefaultValue: String? = nil,
            envelopeStampingDefaultValueMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            exitPrompt: String? = nil,
            exitPromptMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            expressSend: String? = nil,
            expressSendAllowTabs: String? = nil,
            expressSendAllowTabsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            expressSendMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            externalDocumentSources: Docusign.Esignature.ExternalDocumentSources? = nil,
            externalSignaturePadType: String? = nil,
            externalSignaturePadTypeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            faxOutEnabled: String? = nil,
            faxOutEnabledMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            finishReminder: String? = nil,
            finishReminderMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            forbidAddingUserStamps: String? = nil,
            forbidAddingUserStampsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            guidedFormsHtmlAllowed: String? = nil,
            guidedFormsHtmlAllowedMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            guidedFormsHtmlConversionPolicy: String? = nil,
            guidedFormsHtmlConversionPolicyMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            hasRecipientConnectClaimedDomain: String? = nil,
            hideAccountAddressInCoC: String? = nil,
            hideAccountAddressInCoCMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            hidePricing: String? = nil,
            hidePricingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            idCheckConfigurations: [Docusign.Esignature.IdCheckConfiguration]? = nil,
            idCheckExpire: String? = nil,
            idCheckExpireDays: String? = nil,
            idCheckExpireDaysMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            idCheckExpireMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            idCheckExpireMinutes: String? = nil,
            idCheckExpireMinutesMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            idCheckRequired: String? = nil,
            idCheckRequiredMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            identityVerification: [Docusign.Esignature.AccountIdentityVerificationWorkflow]? = nil,
            identityVerificationMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            idfxKbaAuthenticationOverride: String? = nil,
            idfxKbaAuthenticationOverrideMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            idfxPhoneAuthenticationOverride: String? = nil,
            idfxPhoneAuthenticationOverrideMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            ignoreErrorIfAnchorTabNotFound: String? = nil,
            ignoreErrorIfAnchorTabNotFoundMetadataEnabled: Docusign.Esignature.SettingsMetadata? = nil,
            inPersonIdCheckQuestion: String? = nil,
            inPersonIdCheckQuestionMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            inPersonSigningEnabled: String? = nil,
            inPersonSigningEnabledMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            inSessionEnabled: String? = nil,
            inSessionEnabledMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            inSessionSuppressEmails: String? = nil,
            inSessionSuppressEmailsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            isConnectDocumentFieldsEnabled: String? = nil,
            isvEmbed: String? = nil,
            isvEmbedMetaData: Docusign.Esignature.SettingsMetadata? = nil,
            isvOemEmbed: String? = nil,
            isvOemEmbedMetaData: Docusign.Esignature.SettingsMetadata? = nil,
            linkedExternalPrimaryAccounts: [Docusign.Esignature.LinkedExternalPrimaryAccount]? = nil,
            maestroPlanLevels: String? = nil,
            maestroPlanLevelsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            maximumSigningGroups: String? = nil,
            maximumSigningGroupsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            maximumUsersPerSigningGroup: String? = nil,
            maximumUsersPerSigningGroupMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            maxNumberOfCustomStamps: String? = nil,
            mergeMixedModeResults: String? = nil,
            mergeMixedModeResultsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            mobileSessionTimeout: String? = nil,
            mobileSessionTimeoutMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            numberOfActiveCustomStamps: String? = nil,
            optInMobileSigningV02: String? = nil,
            optInMobileSigningV02Metadata: Docusign.Esignature.SettingsMetadata? = nil,
            optInUniversalSignatures: String? = nil,
            optOutAutoNavTextAndTabColorUpdates: String? = nil,
            optOutAutoNavTextAndTabColorUpdatesMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            optOutNewPlatformSeal: String? = nil,
            optOutNewPlatformSealPlatformMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            originalAccountSite: String? = nil,
            participantCopyOptOut: String? = nil,
            participantCopyOptOutMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            pdfMaxChunkedUploadPartSize: String? = nil,
            pdfMaxChunkedUploadPartSizeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            pdfMaxChunkedUploadTotalSize: String? = nil,
            pdfMaxChunkedUploadTotalSizeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            pdfMaxIndividualUploadSize: String? = nil,
            pdfMaxIndividualUploadSizeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            phoneAuthRecipientMayProvidePhoneNumber: String? = nil,
            phoneAuthRecipientMayProvidePhoneNumberMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            pkiSignDownloadedPdfDocs: String? = nil,
            pkiSignDownloadedPdfDocsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            readOnlyMode: String? = nil,
            readOnlyModeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            recipientsCanSignOffline: String? = nil,
            recipientsCanSignOfflineMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            recipientSigningAutoNavigationControl: String? = nil,
            recipientSigningAutoNavigationControlMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            recycleBinEnvelopeRetention: String? = nil,
            recycleBinEnvelopeRetentionMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            require21CfRpt11Compliance: String? = nil,
            require21CfRpt11ComplianceMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            requireDeclineReason: String? = nil,
            requireDeclineReasonMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            requireExternalUserManagement: String? = nil,
            requireExternalUserManagementMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            requireSignerCertificateType: String? = nil,
            requireSignerCertificateTypeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            rsaVeridAccountName: String? = nil,
            rsaVeridPassword: String? = nil,
            rsaVeridRuleset: String? = nil,
            rsaVeridUserId: String? = nil,
            selfSignedRecipientEmailDocument: String? = nil,
            selfSignedRecipientEmailDocumentMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            selfSignedRecipientEmailDocumentUserOverride: String? = nil,
            selfSignedRecipientEmailDocumentUserOverrideMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            senderCanSignInEachLocation: String? = nil,
            senderCanSignInEachLocationMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            senderMustAuthenticateSigning: String? = nil,
            senderMustAuthenticateSigningMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            sendingTagsFontColor: String? = nil,
            sendingTagsFontColorMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            sendingTagsFontName: String? = nil,
            sendingTagsFontNameMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            sendingTagsFontSize: String? = nil,
            sendingTagsFontSizeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            sendLockoutRecipientNotification: String? = nil,
            sendLockoutRecipientNotificationMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            sendToCertifiedDeliveryEnabled: String? = nil,
            sendToCertifiedDeliveryEnabledMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            sessionTimeout: String? = nil,
            sessionTimeoutMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            setRecipEmailLang: String? = nil,
            setRecipEmailLangMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            setRecipSignLang: String? = nil,
            setRecipSignLangMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            sharedTemplateFolders: String? = nil,
            sharedTemplateFoldersMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            showCompleteDialogInEmbeddedSession: String? = nil,
            showCompleteDialogInEmbeddedSessionMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            showConditionalRoutingOnSend: String? = nil,
            showConditionalRoutingOnSendMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            showInitialConditionalFields: String? = nil,
            showInitialConditionalFieldsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            showLocalizedWatermarks: String? = nil,
            showLocalizedWatermarksMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            showMaskedFieldsWhenDownloadingDocumentAsSender: String? = nil,
            showMaskedFieldsWhenDownloadingDocumentAsSenderMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            showTutorials: String? = nil,
            showTutorialsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            signatureProviders: [String]? = nil,
            signatureProvidersMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            signDateFormat: String? = nil,
            signDateFormatMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            signDateTimeAccountLanguageOverride: String? = nil,
            signDateTimeAccountLanguageOverrideMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            signDateTimeAccountTimezoneOverride: String? = nil,
            signDateTimeAccountTimezoneOverrideMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            signerAttachCertificateToEnvelopePdf: String? = nil,
            signerAttachCertificateToEnvelopePdfMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            signerAttachConcat: String? = nil,
            signerAttachConcatMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            signerCanCreateAccount: String? = nil,
            signerCanCreateAccountMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            signerCanSignOnMobile: String? = nil,
            signerCanSignOnMobileMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            signerInSessionUseEnvelopeCompleteEmail: String? = nil,
            signerInSessionUseEnvelopeCompleteEmailMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            signerLoginRequirements: String? = nil,
            signerLoginRequirementsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            signerMustHaveAccount: String? = nil,
            signerMustHaveAccountMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            signerMustLoginToSign: String? = nil,
            signerMustLoginToSignMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            signerShowSecureFieldInitialValues: String? = nil,
            signerShowSecureFieldInitialValuesMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            signingSessionTimeout: String? = nil,
            signingSessionTimeoutMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            signingUiVersion: String? = nil,
            signingUiVersionMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            signTimeFormat: String? = nil,
            signTimeFormatMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            signTimeShowAmPm: String? = nil,
            signTimeShowAmPmMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            simplifiedSendingEnabled: String? = nil,
            simplifiedSendingEnabledMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            singleSignOnEnabled: String? = nil,
            singleSignOnEnabledMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            skipAuthCompletedEnvelopes: String? = nil,
            skipAuthCompletedEnvelopesMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            socialIdRecipAuth: String? = nil,
            socialIdRecipAuthMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            specifyDocumentVisibility: String? = nil,
            specifyDocumentVisibilityMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            startInAdvancedCorrect: String? = nil,
            startInAdvancedCorrectMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            supplementalDocumentsMustAccept: String? = nil,
            supplementalDocumentsMustAcceptMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            supplementalDocumentsMustRead: String? = nil,
            supplementalDocumentsMustReadMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            supplementalDocumentsMustView: String? = nil,
            supplementalDocumentsMustViewMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            suppressCertificateEnforcement: String? = nil,
            suppressCertificateEnforcementMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            tabAccountSettings: Docusign.Esignature.Indirect<Docusign.Esignature.TabAccountSettings>? = nil,
            timezoneOffsetApi: String? = nil,
            timezoneOffsetApiMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            timezoneOffsetUi: String? = nil,
            timezoneOffsetUiMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            universalSignatureOptIn: String? = nil,
            universalSignatureSkipPlatformSignature: String? = nil,
            universalSignatureSkipPlatformSignatureMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            useAccountLevelEmail: String? = nil,
            useAccountLevelEmailMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            useConsumerDisclosure: String? = nil,
            useConsumerDisclosureMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            useConsumerDisclosureWithinAccount: String? = nil,
            useConsumerDisclosureWithinAccountMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            useDerivedKeys: String? = nil,
            useDerivedKeysMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            useDocuSignExpressSignerCertificate: String? = nil,
            useDocuSignExpressSignerCertificateMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            useEnvelopeSearchMixedMode: String? = nil,
            useEnvelopeSearchMixedModeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            useMultiAppGroupsData: String? = nil,
            useMultiAppGroupsDataMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            useNewBlobForPdf: String? = nil,
            useNewBlobForPdfMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            useNewEnvelopeSearch: String? = nil,
            useNewEnvelopeSearchMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            useNewEnvelopeSearchOnlyWhenSearchingAfterDate: String? = nil,
            useNewEnvelopeSearchOnlyWhenSearchingAfterDateMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            useNewEnvelopeSearchOnlyWithSearchTerm: String? = nil,
            useNewEnvelopeSearchOnlyWithSearchTermMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            useSafeSignerCertificates: String? = nil,
            useSafeSignerCertificatesMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            usesApi: String? = nil,
            usesApiMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            useSignatureProviderPlatform: String? = nil,
            useSignatureProviderPlatformMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            useSmartContractsV1: String? = nil,
            validationsAllowed: String? = nil,
            validationsAllowedMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            validationsBrand: String? = nil,
            validationsBrandMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            validationsCadence: String? = nil,
            validationsCadenceMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            validationsEnabled: String? = nil,
            validationsEnabledMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            validationsReport: String? = nil,
            validationsReportMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            waterMarkEnabled: String? = nil,
            waterMarkEnabledMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            writeReminderToEnvelopeHistory: String? = nil,
            writeReminderToEnvelopeHistoryMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            wurflMinAllowableScreenSize: String? = nil,
            wurflMinAllowableScreenSizeMetadata: Docusign.Esignature.SettingsMetadata? = nil
        ) {
            self.accessCodeFormat = accessCodeFormat
            self.accountDateTimeFormat = accountDateTimeFormat
            self.accountDateTimeFormatMetadata = accountDateTimeFormatMetadata
            self.accountDefaultLanguage = accountDefaultLanguage
            self.accountDefaultLanguageMetadata = accountDefaultLanguageMetadata
            self.accountName = accountName
            self.accountNameMetadata = accountNameMetadata
            self.accountNotification = accountNotification
            self.accountUiSettings = accountUiSettings
            self.additionalSettings = additionalSettings
            self.adoptSigConfig = adoptSigConfig
            self.adoptSigConfigMetadata = adoptSigConfigMetadata
            self.advancedCorrect = advancedCorrect
            self.advancedCorrectMetadata = advancedCorrectMetadata
            self.advancedSearchEnableTabField = advancedSearchEnableTabField
            self.advancedSearchEnableTabFieldMetadata = advancedSearchEnableTabFieldMetadata
            self.advancedSearchEnableTemplateIdField = advancedSearchEnableTemplateIdField
            self.advancedSearchEnableTemplateIdFieldMetadata = advancedSearchEnableTemplateIdFieldMetadata
            self.advancedSearchEnableTemplateNameField = advancedSearchEnableTemplateNameField
            self.advancedSearchEnableTemplateNameFieldMetadata = advancedSearchEnableTemplateNameFieldMetadata
            self.aiAssistedWebFormCreationLevel = aiAssistedWebFormCreationLevel
            self.aiAssistedWebFormCreationLevelMetadata = aiAssistedWebFormCreationLevelMetadata
            self.allowAccessCodeFormat = allowAccessCodeFormat
            self.allowAccessCodeFormatMetadata = allowAccessCodeFormatMetadata
            self.allowAccountManagementGranular = allowAccountManagementGranular
            self.allowAccountManagementGranularMetadata = allowAccountManagementGranularMetadata
            self.allowAccountMemberNameChange = allowAccountMemberNameChange
            self.allowAccountMemberNameChangeMetadata = allowAccountMemberNameChangeMetadata
            self.allowAce = allowAce
            self.allowAceMetadata = allowAceMetadata
            self.allowAdvancedRecipientRoutingConditional = allowAdvancedRecipientRoutingConditional
            self.allowAdvancedRecipientRoutingConditionalMetadata = allowAdvancedRecipientRoutingConditionalMetadata
            self.allowAgentNameEmailEdit = allowAgentNameEmailEdit
            self.allowAgentNameEmailEditMetadata = allowAgentNameEmailEditMetadata
            self.allowAgreementActions = allowAgreementActions
            self.allowAgreementActionsMetadata = allowAgreementActionsMetadata
            self.allowAgreementOrchestrations = allowAgreementOrchestrations
            self.allowAgreementOrchestrationsMetadata = allowAgreementOrchestrationsMetadata
            self.allowAutoNavSettings = allowAutoNavSettings
            self.allowAutoNavSettingsMetadata = allowAutoNavSettingsMetadata
            self.allowAutoTagging = allowAutoTagging
            self.allowAutoTaggingMetadata = allowAutoTaggingMetadata
            self.allowBulkSend = allowBulkSend
            self.allowBulkSendMetadata = allowBulkSendMetadata
            self.allowByoidv = allowByoidv
            self.allowByoidvMetadata = allowByoidvMetadata
            self.allowCdWithdraw = allowCdWithdraw
            self.allowCdWithdrawMetadata = allowCdWithdrawMetadata
            self.allowConnectAgreementUi = allowConnectAgreementUi
            self.allowConnectAgreementUiMetadata = allowConnectAgreementUiMetadata
            self.allowConnectAuthoritativeCopyReadyEventUi = allowConnectAuthoritativeCopyReadyEventUi
            self.allowConnectEnvelopeReminderSentEventUi = allowConnectEnvelopeReminderSentEventUi
            self.allowConnectEnvelopeRemovedEvent = allowConnectEnvelopeRemovedEvent
            self.allowConnectExtensionUi = allowConnectExtensionUi
            self.allowConnectHttpListenerConfigs = allowConnectHttpListenerConfigs
            self.allowConnectIdentityVerificationUi = allowConnectIdentityVerificationUi
            self.allowConnectOAuthUi = allowConnectOAuthUi
            self.allowConnectSendFinishLater = allowConnectSendFinishLater
            self.allowConnectSendFinishLaterMetadata = allowConnectSendFinishLaterMetadata
            self.allowConnectUnifiedPayloadUi = allowConnectUnifiedPayloadUi
            self.allowConnectWorkspaceUploadRequestUi = allowConnectWorkspaceUploadRequestUi
            self.allowConsumerDisclosureOverride = allowConsumerDisclosureOverride
            self.allowConsumerDisclosureOverrideMetadata = allowConsumerDisclosureOverrideMetadata
            self.allowDataDownload = allowDataDownload
            self.allowDataDownloadMetadata = allowDataDownloadMetadata
            self.allowDelayedRouting = allowDelayedRouting
            self.allowDelayedRoutingMetadata = allowDelayedRoutingMetadata
            self.allowDelegatedSigning = allowDelegatedSigning
            self.allowDelegatedSigningMetadata = allowDelegatedSigningMetadata
            self.allowDocGenDocuments = allowDocGenDocuments
            self.allowDocGenDocumentsMetadata = allowDocGenDocumentsMetadata
            self.allowDocumentDisclosures = allowDocumentDisclosures
            self.allowDocumentDisclosuresMetadata = allowDocumentDisclosuresMetadata
            self.allowDocumentsOnSignedEnvelopes = allowDocumentsOnSignedEnvelopes
            self.allowDocumentsOnSignedEnvelopesMetadata = allowDocumentsOnSignedEnvelopesMetadata
            self.allowDocumentVisibility = allowDocumentVisibility
            self.allowDocumentVisibilityMetadata = allowDocumentVisibilityMetadata
            self.allowEditingEnvelopesOnBehalfOfOthers = allowEditingEnvelopesOnBehalfOfOthers
            self.allowEditingEnvelopesOnBehalfOfOthersMetadata = allowEditingEnvelopesOnBehalfOfOthersMetadata
            self.allowEHankoStamps = allowEHankoStamps
            self.allowEHankoStampsMetadata = allowEHankoStampsMetadata
            self.allowENoteEOriginal = allowENoteEOriginal
            self.allowENoteEOriginalMetadata = allowENoteEOriginalMetadata
            self.allowEnvelopeCorrect = allowEnvelopeCorrect
            self.allowEnvelopeCorrectMetadata = allowEnvelopeCorrectMetadata
            self.allowEnvelopeCustodyTransfer = allowEnvelopeCustodyTransfer
            self.allowEnvelopeCustodyTransferMetadata = allowEnvelopeCustodyTransferMetadata
            self.allowEnvelopeCustomFields = allowEnvelopeCustomFields
            self.allowEnvelopeCustomFieldsMetadata = allowEnvelopeCustomFieldsMetadata
            self.allowEnvelopePublishReporting = allowEnvelopePublishReporting
            self.allowEnvelopePublishReportingMetadata = allowEnvelopePublishReportingMetadata
            self.allowEnvelopeReporting = allowEnvelopeReporting
            self.allowEnvelopeReportingMetadata = allowEnvelopeReportingMetadata
            self.allowExpression = allowExpression
            self.allowExpressionMetadata = allowExpressionMetadata
            self.allowExpressSignerCertificate = allowExpressSignerCertificate
            self.allowExpressSignerCertificateMetadata = allowExpressSignerCertificateMetadata
            self.allowExtendedSendingResourceFile = allowExtendedSendingResourceFile
            self.allowExtendedSendingResourceFileMetadata = allowExtendedSendingResourceFileMetadata
            self.allowExternalLinkedAccounts = allowExternalLinkedAccounts
            self.allowExternalLinkedAccountsMetadata = allowExternalLinkedAccountsMetadata
            self.allowExternalSignaturePad = allowExternalSignaturePad
            self.allowExternalSignaturePadMetadata = allowExternalSignaturePadMetadata
            self.allowFedRampIdvLevel1 = allowFedRampIdvLevel1
            self.allowFedRampIdvLevel1Metadata = allowFedRampIdvLevel1Metadata
            self.allowFedRampIdvLevel2 = allowFedRampIdvLevel2
            self.allowFedRampIdvLevel2Metadata = allowFedRampIdvLevel2Metadata
            self.allowIdvForEuQualifiedSignatures = allowIdvForEuQualifiedSignatures
            self.allowIdvForEuQualifiedSignaturesMetadata = allowIdvForEuQualifiedSignaturesMetadata
            self.allowIdvLevel1 = allowIdvLevel1
            self.allowIdvLevel1Metadata = allowIdvLevel1Metadata
            self.allowIdvLevel1Trial = allowIdvLevel1Trial
            self.allowIdvLevel1TrialMetadata = allowIdvLevel1TrialMetadata
            self.allowIdvLevel2 = allowIdvLevel2
            self.allowIdvLevel2Metadata = allowIdvLevel2Metadata
            self.allowIdvLevel3 = allowIdvLevel3
            self.allowIdvLevel3Metadata = allowIdvLevel3Metadata
            self.allowIdvPlatform = allowIdvPlatform
            self.allowIdvPlatformMetadata = allowIdvPlatformMetadata
            self.allowIdvRiskAssessment = allowIdvRiskAssessment
            self.allowIdvRiskAssessmentMetadata = allowIdvRiskAssessmentMetadata
            self.allowInPerson = allowInPerson
            self.allowInPersonElectronicNotary = allowInPersonElectronicNotary
            self.allowInPersonElectronicNotaryMetadata = allowInPersonElectronicNotaryMetadata
            self.allowInPersonMetadata = allowInPersonMetadata
            self.allowManagedStamps = allowManagedStamps
            self.allowManagedStampsMetadata = allowManagedStampsMetadata
            self.allowManagingEnvelopesOnBehalfOfOthers = allowManagingEnvelopesOnBehalfOfOthers
            self.allowManagingEnvelopesOnBehalfOfOthersMetadata = allowManagingEnvelopesOnBehalfOfOthersMetadata
            self.allowMarkup = allowMarkup
            self.allowMarkupMetadata = allowMarkupMetadata
            self.allowMemberTimeZone = allowMemberTimeZone
            self.allowMemberTimeZoneMetadata = allowMemberTimeZoneMetadata
            self.allowMergeFields = allowMergeFields
            self.allowMergeFieldsMetadata = allowMergeFieldsMetadata
            self.allowMultipleBrandProfiles = allowMultipleBrandProfiles
            self.allowMultipleBrandProfilesMetadata = allowMultipleBrandProfilesMetadata
            self.allowMultipleSignerAttachments = allowMultipleSignerAttachments
            self.allowMultipleSignerAttachmentsMetadata = allowMultipleSignerAttachmentsMetadata
            self.allowNonUsPhoneAuth = allowNonUsPhoneAuth
            self.allowNonUsPhoneAuthMetadata = allowNonUsPhoneAuthMetadata
            self.allowOcrOfEnvelopeDocuments = allowOcrOfEnvelopeDocuments
            self.allowOcrOfEnvelopeDocumentsMetadata = allowOcrOfEnvelopeDocumentsMetadata
            self.allowOfflineSigning = allowOfflineSigning
            self.allowOfflineSigningMetadata = allowOfflineSigningMetadata
            self.allowOnlyStandaloneWebForms = allowOnlyStandaloneWebForms
            self.allowOnlyStandaloneWebFormsMetadata = allowOnlyStandaloneWebFormsMetadata
            self.allowOpenTrustSignerCertificate = allowOpenTrustSignerCertificate
            self.allowOpenTrustSignerCertificateMetadata = allowOpenTrustSignerCertificateMetadata
            self.allowOrganizationBranding = allowOrganizationBranding
            self.allowOrganizationBrandingMetadata = allowOrganizationBrandingMetadata
            self.allowOrganizationDocusignMonitor = allowOrganizationDocusignMonitor
            self.allowOrganizationDocusignMonitorFree = allowOrganizationDocusignMonitorFree
            self.allowOrganizationDocusignMonitorFreeMetadata = allowOrganizationDocusignMonitorFreeMetadata
            self.allowOrganizationDocusignMonitorMetadata = allowOrganizationDocusignMonitorMetadata
            self.allowOrganizationDomainUserManagement = allowOrganizationDomainUserManagement
            self.allowOrganizationDomainUserManagementMetadata = allowOrganizationDomainUserManagementMetadata
            self.allowOrganizations = allowOrganizations
            self.allowOrganizationsMetadata = allowOrganizationsMetadata
            self.allowOrganizationSsoManagement = allowOrganizationSsoManagement
            self.allowOrganizationSsoManagementMetadata = allowOrganizationSsoManagementMetadata
            self.allowOrganizationToUseInPersonElectronicNotary = allowOrganizationToUseInPersonElectronicNotary
            self.allowOrganizationToUseInPersonElectronicNotaryMetadata = allowOrganizationToUseInPersonElectronicNotaryMetadata
            self.allowOrganizationToUseRemoteNotary = allowOrganizationToUseRemoteNotary
            self.allowOrganizationToUseRemoteNotaryMetadata = allowOrganizationToUseRemoteNotaryMetadata
            self.allowOrganizationToUseThirdPartyElectronicNotary = allowOrganizationToUseThirdPartyElectronicNotary
            self.allowOrganizationToUseThirdPartyElectronicNotaryMetadata = allowOrganizationToUseThirdPartyElectronicNotaryMetadata
            self.allowParticipantRecipientType = allowParticipantRecipientType
            self.allowParticipantRecipientTypeMetadata = allowParticipantRecipientTypeMetadata
            self.allowPaymentProcessing = allowPaymentProcessing
            self.allowPaymentProcessingMetadata = allowPaymentProcessingMetadata
            self.allowPendingDestinationUrlEdition = allowPendingDestinationUrlEdition
            self.allowPendingDestinationUrlEditionMetadata = allowPendingDestinationUrlEditionMetadata
            self.allowPerformanceAnalytics = allowPerformanceAnalytics
            self.allowPerformanceAnalyticsMetadata = allowPerformanceAnalyticsMetadata
            self.allowPhoneAuthentication = allowPhoneAuthentication
            self.allowPhoneAuthenticationMetadata = allowPhoneAuthenticationMetadata
            self.allowPhoneAuthOverride = allowPhoneAuthOverride
            self.allowPhoneAuthOverrideMetadata = allowPhoneAuthOverrideMetadata
            self.allowPrivateSigningGroups = allowPrivateSigningGroups
            self.allowPrivateSigningGroupsMetadata = allowPrivateSigningGroupsMetadata
            self.allowRecipientConnect = allowRecipientConnect
            self.allowRecipientConnectMetadata = allowRecipientConnectMetadata
            self.allowReminders = allowReminders
            self.allowRemindersMetadata = allowRemindersMetadata
            self.allowRemoteNotary = allowRemoteNotary
            self.allowRemoteNotaryMetadata = allowRemoteNotaryMetadata
            self.allowResourceFileBranding = allowResourceFileBranding
            self.allowResourceFileBrandingMetadata = allowResourceFileBrandingMetadata
            self.allowSafeBioPharmaSignerCertificate = allowSafeBioPharmaSignerCertificate
            self.allowSafeBioPharmaSignerCertificateMetadata = allowSafeBioPharmaSignerCertificateMetadata
            self.allowScheduledSending = allowScheduledSending
            self.allowScheduledSendingMetadata = allowScheduledSendingMetadata
            self.allowSecurityAppliance = allowSecurityAppliance
            self.allowSecurityApplianceMetadata = allowSecurityApplianceMetadata
            self.allowSendingEnvelopesOnBehalfOfOthers = allowSendingEnvelopesOnBehalfOfOthers
            self.allowSendingEnvelopesOnBehalfOfOthersMetadata = allowSendingEnvelopesOnBehalfOfOthersMetadata
            self.allowSendToCertifiedDelivery = allowSendToCertifiedDelivery
            self.allowSendToCertifiedDeliveryMetadata = allowSendToCertifiedDeliveryMetadata
            self.allowSendToIntermediary = allowSendToIntermediary
            self.allowSendToIntermediaryMetadata = allowSendToIntermediaryMetadata
            self.allowServerTemplates = allowServerTemplates
            self.allowServerTemplatesMetadata = allowServerTemplatesMetadata
            self.allowSetEmbeddedRecipientStartUrl = allowSetEmbeddedRecipientStartUrl
            self.allowSetEmbeddedRecipientStartUrlMetadata = allowSetEmbeddedRecipientStartUrlMetadata
            self.allowSharedTabs = allowSharedTabs
            self.allowSharedTabsMetadata = allowSharedTabsMetadata
            self.allowSignatureStamps = allowSignatureStamps
            self.allowSignatureStampsMetadata = allowSignatureStampsMetadata
            self.allowSignDocumentFromHomePage = allowSignDocumentFromHomePage
            self.allowSignDocumentFromHomePageMetadata = allowSignDocumentFromHomePageMetadata
            self.allowSignerReassign = allowSignerReassign
            self.allowSignerReassignMetadata = allowSignerReassignMetadata
            self.allowSignerReassignOverride = allowSignerReassignOverride
            self.allowSignerReassignOverrideMetadata = allowSignerReassignOverrideMetadata
            self.allowSigningExtensions = allowSigningExtensions
            self.allowSigningExtensionsMetadata = allowSigningExtensionsMetadata
            self.allowSigningGroups = allowSigningGroups
            self.allowSigningGroupsMetadata = allowSigningGroupsMetadata
            self.allowSigningInsights = allowSigningInsights
            self.allowSigningInsightsMetadata = allowSigningInsightsMetadata
            self.allowSigningRadioDeselect = allowSigningRadioDeselect
            self.allowSigningRadioDeselectMetadata = allowSigningRadioDeselectMetadata
            self.allowSignNow = allowSignNow
            self.allowSignNowMetadata = allowSignNowMetadata
            self.allowSmsDelivery = allowSmsDelivery
            self.allowSmsDeliveryMetadata = allowSmsDeliveryMetadata
            self.allowSocialIdLogin = allowSocialIdLogin
            self.allowSocialIdLoginMetadata = allowSocialIdLoginMetadata
            self.allowSupplementalDocuments = allowSupplementalDocuments
            self.allowSupplementalDocumentsMetadata = allowSupplementalDocumentsMetadata
            self.allowThirdPartyElectronicNotary = allowThirdPartyElectronicNotary
            self.allowThirdPartyElectronicNotaryMetadata = allowThirdPartyElectronicNotaryMetadata
            self.allowTransactionsWorkspace = allowTransactionsWorkspace
            self.allowTransactionsWorkspaceMetadata = allowTransactionsWorkspaceMetadata
            self.allowTransactionsWorkspaceOriginal = allowTransactionsWorkspaceOriginal
            self.allowTransactionsWorkspaceOriginalMetadata = allowTransactionsWorkspaceOriginalMetadata
            self.allowUsersToAccessDirectory = allowUsersToAccessDirectory
            self.allowUsersToAccessDirectoryMetadata = allowUsersToAccessDirectoryMetadata
            self.allowValueInsights = allowValueInsights
            self.allowValueInsightsMetadata = allowValueInsightsMetadata
            self.allowWebForms = allowWebForms
            self.allowWebFormsMetadata = allowWebFormsMetadata
            self.allowWhatsAppDelivery = allowWhatsAppDelivery
            self.allowWhatsAppDeliveryMetadata = allowWhatsAppDeliveryMetadata
            self.anchorPopulationScope = anchorPopulationScope
            self.anchorPopulationScopeMetadata = anchorPopulationScopeMetadata
            self.anchorTagVersionedPlacementEnabled = anchorTagVersionedPlacementEnabled
            self.anchorTagVersionedPlacementMetadataEnabled = anchorTagVersionedPlacementMetadataEnabled
            self.attachCompletedEnvelope = attachCompletedEnvelope
            self.attachCompletedEnvelopeMetadata = attachCompletedEnvelopeMetadata
            self.authenticationCheck = authenticationCheck
            self.authenticationCheckMetadata = authenticationCheckMetadata
            self.autoNavRule = autoNavRule
            self.autoNavRuleMetadata = autoNavRuleMetadata
            self.autoProvisionSignerAccount = autoProvisionSignerAccount
            self.autoProvisionSignerAccountMetadata = autoProvisionSignerAccountMetadata
            self.bccEmailArchive = bccEmailArchive
            self.bccEmailArchiveMetadata = bccEmailArchiveMetadata
            self.betaSwitchConfiguration = betaSwitchConfiguration
            self.betaSwitchConfigurationMetadata = betaSwitchConfigurationMetadata
            self.billingAddress = billingAddress
            self.billingAddressMetadata = billingAddressMetadata
            self.bulkSend = bulkSend
            self.bulkSendActionResendLimit = bulkSendActionResendLimit
            self.bulkSendMaxCopiesInBatch = bulkSendMaxCopiesInBatch
            self.bulkSendMaxUnprocessedEnvelopesCount = bulkSendMaxUnprocessedEnvelopesCount
            self.bulkSendMetadata = bulkSendMetadata
            self.canSelfBrandSend = canSelfBrandSend
            self.canSelfBrandSendMetadata = canSelfBrandSendMetadata
            self.canSelfBrandSign = canSelfBrandSign
            self.canSelfBrandSignMetadata = canSelfBrandSignMetadata
            self.canUseSalesforceOAuth = canUseSalesforceOAuth
            self.canUseSalesforceOAuthMetadata = canUseSalesforceOAuthMetadata
            self.captureVoiceRecording = captureVoiceRecording
            self.captureVoiceRecordingMetadata = captureVoiceRecordingMetadata
            self.cfr21SimplifiedSigningEnabled = cfr21SimplifiedSigningEnabled
            self.cfr21SimplifiedSigningEnabledMetadata = cfr21SimplifiedSigningEnabledMetadata
            self.cfrUseWideImage = cfrUseWideImage
            self.cfrUseWideImageMetadata = cfrUseWideImageMetadata
            self.checkForMultipleAdminsOnAccount = checkForMultipleAdminsOnAccount
            self.checkForMultipleAdminsOnAccountMetadata = checkForMultipleAdminsOnAccountMetadata
            self.chromeSignatureEnabled = chromeSignatureEnabled
            self.chromeSignatureEnabledMetadata = chromeSignatureEnabledMetadata
            self.cloudReady = cloudReady
            self.commentEmailShowMessageText = commentEmailShowMessageText
            self.commentEmailShowMessageTextMetadata = commentEmailShowMessageTextMetadata
            self.commentsAllowEnvelopeOverride = commentsAllowEnvelopeOverride
            self.commentsAllowEnvelopeOverrideMetadata = commentsAllowEnvelopeOverrideMetadata
            self.conditionalFieldsEnabled = conditionalFieldsEnabled
            self.conditionalFieldsEnabledMetadata = conditionalFieldsEnabledMetadata
            self.consumerDisclosureFrequency = consumerDisclosureFrequency
            self.consumerDisclosureFrequencyMetadata = consumerDisclosureFrequencyMetadata
            self.convertPdfFields = convertPdfFields
            self.convertPdfFieldsMetadata = convertPdfFieldsMetadata
            self.customExtractionPlanLevels = customExtractionPlanLevels
            self.customExtractionPlanLevelsMetadata = customExtractionPlanLevelsMetadata
            self.dataPopulationScope = dataPopulationScope
            self.dataPopulationScopeMetadata = dataPopulationScopeMetadata
            self.defaultSigningResponsiveView = defaultSigningResponsiveView
            self.defaultSigningResponsiveViewMetadata = defaultSigningResponsiveViewMetadata
            self.defaultSigningResponsiveViewUseGrade = defaultSigningResponsiveViewUseGrade
            self.defaultSigningResponsiveViewUseGradeMetadata = defaultSigningResponsiveViewUseGradeMetadata
            self.defaultToAdvancedEnvelopesFilterForm = defaultToAdvancedEnvelopesFilterForm
            self.defaultToAdvancedEnvelopesFilterFormMetadata = defaultToAdvancedEnvelopesFilterFormMetadata
            self.disableAutoTemplateMatching = disableAutoTemplateMatching
            self.disableAutoTemplateMatchingMetadata = disableAutoTemplateMatchingMetadata
            self.disableLegacyKba = disableLegacyKba
            self.disableLegacyKbaMetadata = disableLegacyKbaMetadata
            self.disableLegacySharedEnvelopes = disableLegacySharedEnvelopes
            self.disableLegacySharedEnvelopesMetadata = disableLegacySharedEnvelopesMetadata
            self.disableMobileApp = disableMobileApp
            self.disableMobileAppMetadata = disableMobileAppMetadata
            self.disableMobilePushNotifications = disableMobilePushNotifications
            self.disableMobilePushNotificationsMetadata = disableMobilePushNotificationsMetadata
            self.disableMobileSending = disableMobileSending
            self.disableMobileSendingMetadata = disableMobileSendingMetadata
            self.disableMultipleSessions = disableMultipleSessions
            self.disableMultipleSessionsMetadata = disableMultipleSessionsMetadata
            self.disablePurgeNotificationsForSenderMetadata = disablePurgeNotificationsForSenderMetadata
            self.disableSignerCertView = disableSignerCertView
            self.disableSignerCertViewMetadata = disableSignerCertViewMetadata
            self.disableSignerHistoryView = disableSignerHistoryView
            self.disableSignerHistoryViewMetadata = disableSignerHistoryViewMetadata
            self.disableStyleSignature = disableStyleSignature
            self.disableStyleSignatureMetadata = disableStyleSignatureMetadata
            self.disableUploadSignature = disableUploadSignature
            self.disableUploadSignatureMetadata = disableUploadSignatureMetadata
            self.disableUserSharing = disableUserSharing
            self.disableUserSharingMetadata = disableUserSharingMetadata
            self.displayBetaSwitch = displayBetaSwitch
            self.displayBetaSwitchMetadata = displayBetaSwitchMetadata
            self.documentConversionRestrictions = documentConversionRestrictions
            self.documentConversionRestrictionsMetadata = documentConversionRestrictionsMetadata
            self.documentRetention = documentRetention
            self.documentRetentionMetadata = documentRetentionMetadata
            self.documentRetentionPurgeTabs = documentRetentionPurgeTabs
            self.documentVisibility = documentVisibility
            self.documentVisibilityMetadata = documentVisibilityMetadata
            self.draftEnvelopeRetention = draftEnvelopeRetention
            self.draftEnvelopeRetentionMetadata = draftEnvelopeRetentionMetadata
            self.dssSign28411EnableLeavePagePromptRadminOption = dssSign28411EnableLeavePagePromptRadminOption
            self.dssSign29182SlideUpBarRadminOption = dssSign29182SlideUpBarRadminOption
            self.emailTemplateVersion = emailTemplateVersion
            self.emailTemplateVersionMetadata = emailTemplateVersionMetadata
            self.enableAccessCodeGenerator = enableAccessCodeGenerator
            self.enableAccessCodeGeneratorMetadata = enableAccessCodeGeneratorMetadata
            self.enableAccountWideSearch = enableAccountWideSearch
            self.enableAccountWideSearchMetadata = enableAccountWideSearchMetadata
            self.enableAdditionalAdvancedWebFormsFeatures = enableAdditionalAdvancedWebFormsFeatures
            self.enableAdditionalAdvancedWebFormsFeaturesMetadata = enableAdditionalAdvancedWebFormsFeaturesMetadata
            self.enableAdmHealthcare = enableAdmHealthcare
            self.enableAdmHealthcareMetadata = enableAdmHealthcareMetadata
            self.enableAdvancedEnvelopesSearch = enableAdvancedEnvelopesSearch
            self.enableAdvancedEnvelopesSearchMetadata = enableAdvancedEnvelopesSearchMetadata
            self.enableAdvancedPayments = enableAdvancedPayments
            self.enableAdvancedPaymentsMetadata = enableAdvancedPaymentsMetadata
            self.enableAdvancedPowerForms = enableAdvancedPowerForms
            self.enableAdvancedPowerFormsMetadata = enableAdvancedPowerFormsMetadata
            self.enableAdvancedSearch = enableAdvancedSearch
            self.enableAdvancedSearchMetadata = enableAdvancedSearchMetadata
            self.enableAgreementActionsForClm = enableAgreementActionsForClm
            self.enableAgreementActionsForClmMetadata = enableAgreementActionsForClmMetadata
            self.enableAgreementActionsForESign = enableAgreementActionsForESign
            self.enableAgreementActionsForESignMetadata = enableAgreementActionsForESignMetadata
            self.enableAgreementDeskAdvanced = enableAgreementDeskAdvanced
            self.enableAgreementDeskAdvancedMetaData = enableAgreementDeskAdvancedMetaData
            self.enableAiAgents = enableAiAgents
            self.enableAiAgentsMetadata = enableAiAgentsMetadata
            self.enableAiContractReview = enableAiContractReview
            self.enableAiContractReviewMetadata = enableAiContractReviewMetadata
            self.enableAiSenderMessage = enableAiSenderMessage
            self.enableAiSenderMessageMetadata = enableAiSenderMessageMetadata
            self.enableAiSuggestedFields = enableAiSuggestedFields
            self.enableAiSuggestedFieldsAutoPlace = enableAiSuggestedFieldsAutoPlace
            self.enableAiSuggestedFieldsAutoPlaceMetadata = enableAiSuggestedFieldsAutoPlaceMetadata
            self.enableAiSuggestedFieldsMetadata = enableAiSuggestedFieldsMetadata
            self.enableAutoNav = enableAutoNav
            self.enableAutoNavMetadata = enableAutoNavMetadata
            self.enableBatchUpdateEnvelopeTypes = enableBatchUpdateEnvelopeTypes
            self.enableBatchUpdateEnvelopeTypesMetadata = enableBatchUpdateEnvelopeTypesMetadata
            self.enableBccDummyLink = enableBccDummyLink
            self.enableBccDummyLinkMetadata = enableBccDummyLinkMetadata
            self.enableCacPivSignatureGroup = enableCacPivSignatureGroup
            self.enableCacPivSignatureGroupMetadata = enableCacPivSignatureGroupMetadata
            self.enableCalculatedFields = enableCalculatedFields
            self.enableCalculatedFieldsMetadata = enableCalculatedFieldsMetadata
            self.enableCfrRapidSigningEmbeddedAuth = enableCfrRapidSigningEmbeddedAuth
            self.enableCfrRapidSigningEmbeddedAuthMetadata = enableCfrRapidSigningEmbeddedAuthMetadata
            self.enableClickPlus = enableClickPlus
            self.enableClickPlusConditionalContent = enableClickPlusConditionalContent
            self.enableClickPlusConditionalContentMetaData = enableClickPlusConditionalContentMetaData
            self.enableClickPlusCustomFields = enableClickPlusCustomFields
            self.enableClickPlusCustomFieldsMetaData = enableClickPlusCustomFieldsMetaData
            self.enableClickPlusCustomStyle = enableClickPlusCustomStyle
            self.enableClickPlusCustomStyleMetaData = enableClickPlusCustomStyleMetaData
            self.enableClickPlusDynamicContent = enableClickPlusDynamicContent
            self.enableClickPlusDynamicContentMetaData = enableClickPlusDynamicContentMetaData
            self.enableClickPlusMetaData = enableClickPlusMetaData
            self.enableClickwraps = enableClickwraps
            self.enableClickwrapsMetadata = enableClickwrapsMetadata
            self.enableCombinedPdfDownloadForSbs = enableCombinedPdfDownloadForSbs
            self.enableCommentsHistoryDownloadInSigning = enableCommentsHistoryDownloadInSigning
            self.enableCommentsHistoryDownloadInSigningMetadata = enableCommentsHistoryDownloadInSigningMetadata
            self.enableContactSuggestions = enableContactSuggestions
            self.enableContactSuggestionsMetadata = enableContactSuggestionsMetadata
            self.enableContentSearch = enableContentSearch
            self.enableContentSearchMetadata = enableContentSearchMetadata
            self.enableCoupaCoreExtension = enableCoupaCoreExtension
            self.enableCoupaCoreExtensionMetadata = enableCoupaCoreExtensionMetadata
            self.enableCoupaIamConnector = enableCoupaIamConnector
            self.enableCoupaIamConnectorMetadata = enableCoupaIamConnectorMetadata
            self.enableCustomDataVerificationExtensions = enableCustomDataVerificationExtensions
            self.enableCustomDataVerificationExtensionsMetadata = enableCustomDataVerificationExtensionsMetadata
            self.enableCustomerSatisfactionMetricTracking = enableCustomerSatisfactionMetricTracking
            self.enableCustomerSatisfactionMetricTrackingMetadata = enableCustomerSatisfactionMetricTrackingMetadata
            self.enableDataVerificationExtensions = enableDataVerificationExtensions
            self.enableDataVerificationExtensionsMetadata = enableDataVerificationExtensionsMetadata
            self.enableDocumentTemplateLibrary = enableDocumentTemplateLibrary
            self.enableDocumentTemplateLibraryMetadata = enableDocumentTemplateLibraryMetadata
            self.enableDSigEuAdvancedPens = enableDSigEuAdvancedPens
            self.enableDSigEuAdvancedPensMetadata = enableDSigEuAdvancedPensMetadata
            self.enableDSigExpressPens = enableDSigExpressPens
            self.enableDSigExpressPensMetadata = enableDSigExpressPensMetadata
            self.enableDSigIdCheckForAesPens = enableDSigIdCheckForAesPens
            self.enableDSigIdCheckForAesPensMetadata = enableDSigIdCheckForAesPensMetadata
            self.enableDSigIdCheckInPersonForQesPens = enableDSigIdCheckInPersonForQesPens
            self.enableDSigIdCheckInPersonForQesPensMetadata = enableDSigIdCheckInPersonForQesPensMetadata
            self.enableDSigIdCheckRemoteForQesPens = enableDSigIdCheckRemoteForQesPens
            self.enableDSigIdCheckRemoteForQesPensMetadata = enableDSigIdCheckRemoteForQesPensMetadata
            self.enableDSigIdVerificationPens = enableDSigIdVerificationPens
            self.enableDSigIdVerificationPensMetadata = enableDSigIdVerificationPensMetadata
            self.enableDSigIdVerificationPremierPens = enableDSigIdVerificationPremierPens
            self.enableDSigIdVerificationPremierPensMetadata = enableDSigIdVerificationPremierPensMetadata
            self.enableDSigPenGroupEuQes = enableDSigPenGroupEuQes
            self.enableDSigPenGroupEuQesMetadata = enableDSigPenGroupEuQesMetadata
            self.enableDSigPlgEuQesPens = enableDSigPlgEuQesPens
            self.enableDSigPlgEuQesPensMetadata = enableDSigPlgEuQesPensMetadata
            self.enableDsPro = enableDsPro
            self.enableDsProMetadata = enableDsProMetadata
            self.enableEnforceTlsEmailsSettingMetadata = enableEnforceTlsEmailsSettingMetadata
            self.enableEnvelopeStampingByAccountAdmin = enableEnvelopeStampingByAccountAdmin
            self.enableEnvelopeStampingByAccountAdminMetadata = enableEnvelopeStampingByAccountAdminMetadata
            self.enableEnvelopeStampingByDsAdmin = enableEnvelopeStampingByDsAdmin
            self.enableEnvelopeStampingByDsAdminMetadata = enableEnvelopeStampingByDsAdminMetadata
            self.enableESignApiHourlyLimitManagement = enableESignApiHourlyLimitManagement
            self.enableESignApiHourlyLimitManagementMetadata = enableESignApiHourlyLimitManagementMetadata
            self.enableEsignCommunities = enableEsignCommunities
            self.enableEsignCommunitiesMetadata = enableEsignCommunitiesMetadata
            self.enableEsignTaskList = enableEsignTaskList
            self.enableEsignTaskListMetadata = enableEsignTaskListMetadata
            self.enableGenerationWith3PIntegration = enableGenerationWith3PIntegration
            self.enableGenerationWith3PIntegrationMetaData = enableGenerationWith3PIntegrationMetaData
            self.enableGreenhouseApp = enableGreenhouseApp
            self.enableGreenhouseAppMetadata = enableGreenhouseAppMetadata
            self.enableI9OnDemand = enableI9OnDemand
            self.enableI9OnDemandMetadata = enableI9OnDemandMetadata
            self.enableIamClauseLibrary = enableIamClauseLibrary
            self.enableIamClauseLibraryMetadata = enableIamClauseLibraryMetadata
            self.enableIaMforXEmbeddedUx = enableIaMforXEmbeddedUx
            self.enableIaMforXEmbeddedUxMetadata = enableIaMforXEmbeddedUxMetadata
            self.enableIdfxAccountlessSmsAuthForPart11 = enableIdfxAccountlessSmsAuthForPart11
            self.enableIdfxAccountlessSmsAuthForPart11Metadata = enableIdfxAccountlessSmsAuthForPart11Metadata
            self.enableIdfxIntuitKba = enableIdfxIntuitKba
            self.enableIdfxIntuitKbaMetadata = enableIdfxIntuitKbaMetadata
            self.enableIdfxPhoneAuthentication = enableIdfxPhoneAuthentication
            self.enableIdfxPhoneAuthenticationMetadata = enableIdfxPhoneAuthenticationMetadata
            self.enableIdfxPhoneAuthSignatureAuthStatus = enableIdfxPhoneAuthSignatureAuthStatus
            self.enableIdfxPhoneAuthSignatureAuthStatusMetadata = enableIdfxPhoneAuthSignatureAuthStatusMetadata
            self.enableInboxBrowseViewsPoweredByElasticSearch = enableInboxBrowseViewsPoweredByElasticSearch
            self.enableInboxBrowseViewsPoweredByElasticSearchMetadata = enableInboxBrowseViewsPoweredByElasticSearchMetadata
            self.enableInboxRelevanceSort = enableInboxRelevanceSort
            self.enableInboxRelevanceSortMetadata = enableInboxRelevanceSortMetadata
            self.enableInBrowserEditor = enableInBrowserEditor
            self.enableInBrowserEditorMetadata = enableInBrowserEditorMetadata
            self.enableKeyTermsSuggestionsByDocumentType = enableKeyTermsSuggestionsByDocumentType
            self.enableKeyTermsSuggestionsByDocumentTypeMetadata = enableKeyTermsSuggestionsByDocumentTypeMetadata
            self.enableLargeFileSupport = enableLargeFileSupport
            self.enableLargeFileSupportMetadata = enableLargeFileSupportMetadata
            self.enableLegacySharedEnvelopes = enableLegacySharedEnvelopes
            self.enableLegacySharedEnvelopesMetadata = enableLegacySharedEnvelopesMetadata
            self.enableLicenseManagement = enableLicenseManagement
            self.enableLicenseManagementMetadata = enableLicenseManagementMetadata
            self.enableMicrosoftDynamics365Extension = enableMicrosoftDynamics365Extension
            self.enableMicrosoftDynamics365ExtensionMetadata = enableMicrosoftDynamics365ExtensionMetadata
            self.enableMultiUserRepositoryFeatures = enableMultiUserRepositoryFeatures
            self.enableMultiUserRepositoryFeaturesMetadata = enableMultiUserRepositoryFeaturesMetadata
            self.enableNavigatorApiDataIn = enableNavigatorApiDataIn
            self.enableNavigatorApiDataInMetadata = enableNavigatorApiDataInMetadata
            self.enableNavigatorApiDataOut = enableNavigatorApiDataOut
            self.enableNavigatorApiDataOutMetadata = enableNavigatorApiDataOutMetadata
            self.enableNavigatorApiUtilities = enableNavigatorApiUtilities
            self.enableNavigatorApiUtilitiesMetadata = enableNavigatorApiUtilitiesMetadata
            self.enableNavigatorForHr = enableNavigatorForHr
            self.enableNavigatorForHrMetadata = enableNavigatorForHrMetadata
            self.enableNavigatorHierarchyAi = enableNavigatorHierarchyAi
            self.enableNavigatorHierarchyAiMetadata = enableNavigatorHierarchyAiMetadata
            self.enableNavigatorPartialIngestion = enableNavigatorPartialIngestion
            self.enableNavigatorPartialIngestionMetadata = enableNavigatorPartialIngestionMetadata
            self.enableNavigatorTrial = enableNavigatorTrial
            self.enableNavigatorTrialMetadata = enableNavigatorTrialMetadata
            self.enableNotaryOnDemandWitness = enableNotaryOnDemandWitness
            self.enableNotaryOnDemandWitnessMetadata = enableNotaryOnDemandWitnessMetadata
            self.enableObligationManagement = enableObligationManagement
            self.enableObligationManagementMetadata = enableObligationManagementMetadata
            self.enableParticipantRecipientSettingMetadata = enableParticipantRecipientSettingMetadata
            self.enablePaymentProcessing = enablePaymentProcessing
            self.enablePaymentProcessingMetadata = enablePaymentProcessingMetadata
            self.enablePdfaConversion = enablePdfaConversion
            self.enablePdfaConversionMetadata = enablePdfaConversionMetadata
            self.enablePowerForm = enablePowerForm
            self.enablePowerFormDirect = enablePowerFormDirect
            self.enablePowerFormDirectMetadata = enablePowerFormDirectMetadata
            self.enablePowerFormMetadata = enablePowerFormMetadata
            self.enablePremiumDataVerificationExtensions = enablePremiumDataVerificationExtensions
            self.enablePremiumDataVerificationExtensionsMetadata = enablePremiumDataVerificationExtensionsMetadata
            self.enableRecipientDomainValidation = enableRecipientDomainValidation
            self.enableRecipientDomainValidationMetadata = enableRecipientDomainValidationMetadata
            self.enableRecipientMayProvidePhoneNumber = enableRecipientMayProvidePhoneNumber
            self.enableRecipientMayProvidePhoneNumberMetadata = enableRecipientMayProvidePhoneNumberMetadata
            self.enableReportLinks = enableReportLinks
            self.enableReportLinksMetadata = enableReportLinksMetadata
            self.enableRequireSignOnPaper = enableRequireSignOnPaper
            self.enableRequireSignOnPaperMetadata = enableRequireSignOnPaperMetadata
            self.enableReservedDomain = enableReservedDomain
            self.enableReservedDomainMetadata = enableReservedDomainMetadata
            self.enableResponsiveSigning = enableResponsiveSigning
            self.enableResponsiveSigningMetadata = enableResponsiveSigningMetadata
            self.enableReviewerEventsSetting = enableReviewerEventsSetting
            self.enableReviewerEventsSettingMetadata = enableReviewerEventsSettingMetadata
            self.enableSapAribaExtension = enableSapAribaExtension
            self.enableSapAribaExtensionMetaData = enableSapAribaExtensionMetaData
            self.enableScheduledRelease = enableScheduledRelease
            self.enableScheduledReleaseMetadata = enableScheduledReleaseMetadata
            self.enableSearchServiceAzureUri = enableSearchServiceAzureUri
            self.enableSearchServiceAzureUriMetadata = enableSearchServiceAzureUriMetadata
            self.enableSearchSiteSpecificApi = enableSearchSiteSpecificApi
            self.enableSearchSiteSpecificApiMetadata = enableSearchSiteSpecificApiMetadata
            self.enableSendingTagsFontSettings = enableSendingTagsFontSettings
            self.enableSendingTagsFontSettingsMetadata = enableSendingTagsFontSettingsMetadata
            self.enableSendToAgent = enableSendToAgent
            self.enableSendToAgentMetadata = enableSendToAgentMetadata
            self.enableSendToIntermediary = enableSendToIntermediary
            self.enableSendToIntermediaryMetadata = enableSendToIntermediaryMetadata
            self.enableSendToManage = enableSendToManage
            self.enableSendToManageMetadata = enableSendToManageMetadata
            self.enableSequentialSigningApi = enableSequentialSigningApi
            self.enableSequentialSigningApiMetadata = enableSequentialSigningApiMetadata
            self.enableSequentialSigningUi = enableSequentialSigningUi
            self.enableSequentialSigningUiMetadata = enableSequentialSigningUiMetadata
            self.enableSignerAttachments = enableSignerAttachments
            self.enableSignerAttachmentsMetadata = enableSignerAttachmentsMetadata
            self.enableSigningAiFeaturesPlan = enableSigningAiFeaturesPlan
            self.enableSigningAiFeaturesPlanMetadata = enableSigningAiFeaturesPlanMetadata
            self.enableSigningExtensionComments = enableSigningExtensionComments
            self.enableSigningExtensionCommentsMetadata = enableSigningExtensionCommentsMetadata
            self.enableSigningExtensionConversations = enableSigningExtensionConversations
            self.enableSigningExtensionConversationsMetadata = enableSigningExtensionConversationsMetadata
            self.enableSigningGroupContinuePageSetting = enableSigningGroupContinuePageSetting
            self.enableSigningGroupContinuePageSettingMetadata = enableSigningGroupContinuePageSettingMetadata
            self.enableSigningOrderSettingsForAccount = enableSigningOrderSettingsForAccount
            self.enableSigningOrderSettingsForAccountMetadata = enableSigningOrderSettingsForAccountMetadata
            self.enableSignOnPaper = enableSignOnPaper
            self.enableSignOnPaperMetadata = enableSignOnPaperMetadata
            self.enableSignOnPaperOverride = enableSignOnPaperOverride
            self.enableSignOnPaperOverrideMetadata = enableSignOnPaperOverrideMetadata
            self.enableSignWithNotary = enableSignWithNotary
            self.enableSignWithNotaryMetadata = enableSignWithNotaryMetadata
            self.enableSmartContracts = enableSmartContracts
            self.enableSmartContractsMetadata = enableSmartContractsMetadata
            self.enableSmsAuthentication = enableSmsAuthentication
            self.enableSmsAuthenticationMetadata = enableSmsAuthenticationMetadata
            self.enableSmsDeliveryAdditionalNotification = enableSmsDeliveryAdditionalNotification
            self.enableSmsDeliveryAdditionalNotificationMetadata = enableSmsDeliveryAdditionalNotificationMetadata
            self.enableSmsDeliveryPrimary = enableSmsDeliveryPrimary
            self.enableSocialIdLogin = enableSocialIdLogin
            self.enableSocialIdLoginMetadata = enableSocialIdLoginMetadata
            self.enableStrikeThrough = enableStrikeThrough
            self.enableStrikeThroughMetadata = enableStrikeThroughMetadata
            self.enableTickets = enableTickets
            self.enableTicketsMetaData = enableTicketsMetaData
            self.enableTransactionPoint = enableTransactionPoint
            self.enableTransactionPointMetadata = enableTransactionPointMetadata
            self.enableUnifiedRepository = enableUnifiedRepository
            self.enableUnifiedRepositoryMetadata = enableUnifiedRepositoryMetadata
            self.enableVaulting = enableVaulting
            self.enableVaultingMetadata = enableVaultingMetadata
            self.enableWebFormsRuntimeApis = enableWebFormsRuntimeApis
            self.enableWebFormsRuntimeApisMetadata = enableWebFormsRuntimeApisMetadata
            self.enableWebFormsSeparateUserPermissions = enableWebFormsSeparateUserPermissions
            self.enableWebFormsSeparateUserPermissionsMetadata = enableWebFormsSeparateUserPermissionsMetadata
            self.enableWitnessing = enableWitnessing
            self.enableWitnessingMetadata = enableWitnessingMetadata
            self.enableWorkdayFinancialsExtension = enableWorkdayFinancialsExtension
            self.enableWorkdayFinancialsExtensionMetaData = enableWorkdayFinancialsExtensionMetaData
            self.enableWorkdayHrApp = enableWorkdayHrApp
            self.enableWorkdayHrAppMetadata = enableWorkdayHrAppMetadata
            self.enforceTemplateNameUniqueness = enforceTemplateNameUniqueness
            self.enforceTemplateNameUniquenessMetadata = enforceTemplateNameUniquenessMetadata
            self.enforceTlsEmails = enforceTlsEmails
            self.enforceTlsEmailsMetadata = enforceTlsEmailsMetadata
            self.envelopeIntegrationAllowed = envelopeIntegrationAllowed
            self.envelopeIntegrationAllowedMetadata = envelopeIntegrationAllowedMetadata
            self.envelopeIntegrationEnabled = envelopeIntegrationEnabled
            self.envelopeIntegrationEnabledMetadata = envelopeIntegrationEnabledMetadata
            self.envelopeLimitsTotalDocumentSizeAllowedInMb = envelopeLimitsTotalDocumentSizeAllowedInMb
            self.envelopeLimitsTotalDocumentSizeAllowedInMbEnabled = envelopeLimitsTotalDocumentSizeAllowedInMbEnabled
            self.envelopeLimitsTotalDocumentSizeAllowedInMbEnabledMetadata = envelopeLimitsTotalDocumentSizeAllowedInMbEnabledMetadata
            self.envelopeLimitsTotalDocumentSizeAllowedInMbMetadata = envelopeLimitsTotalDocumentSizeAllowedInMbMetadata
            self.envelopeSearchMode = envelopeSearchMode
            self.envelopeSearchModeMetadata = envelopeSearchModeMetadata
            self.envelopeStampingDefaultValue = envelopeStampingDefaultValue
            self.envelopeStampingDefaultValueMetadata = envelopeStampingDefaultValueMetadata
            self.exitPrompt = exitPrompt
            self.exitPromptMetadata = exitPromptMetadata
            self.expressSend = expressSend
            self.expressSendAllowTabs = expressSendAllowTabs
            self.expressSendAllowTabsMetadata = expressSendAllowTabsMetadata
            self.expressSendMetadata = expressSendMetadata
            self.externalDocumentSources = externalDocumentSources
            self.externalSignaturePadType = externalSignaturePadType
            self.externalSignaturePadTypeMetadata = externalSignaturePadTypeMetadata
            self.faxOutEnabled = faxOutEnabled
            self.faxOutEnabledMetadata = faxOutEnabledMetadata
            self.finishReminder = finishReminder
            self.finishReminderMetadata = finishReminderMetadata
            self.forbidAddingUserStamps = forbidAddingUserStamps
            self.forbidAddingUserStampsMetadata = forbidAddingUserStampsMetadata
            self.guidedFormsHtmlAllowed = guidedFormsHtmlAllowed
            self.guidedFormsHtmlAllowedMetadata = guidedFormsHtmlAllowedMetadata
            self.guidedFormsHtmlConversionPolicy = guidedFormsHtmlConversionPolicy
            self.guidedFormsHtmlConversionPolicyMetadata = guidedFormsHtmlConversionPolicyMetadata
            self.hasRecipientConnectClaimedDomain = hasRecipientConnectClaimedDomain
            self.hideAccountAddressInCoC = hideAccountAddressInCoC
            self.hideAccountAddressInCoCMetadata = hideAccountAddressInCoCMetadata
            self.hidePricing = hidePricing
            self.hidePricingMetadata = hidePricingMetadata
            self.idCheckConfigurations = idCheckConfigurations
            self.idCheckExpire = idCheckExpire
            self.idCheckExpireDays = idCheckExpireDays
            self.idCheckExpireDaysMetadata = idCheckExpireDaysMetadata
            self.idCheckExpireMetadata = idCheckExpireMetadata
            self.idCheckExpireMinutes = idCheckExpireMinutes
            self.idCheckExpireMinutesMetadata = idCheckExpireMinutesMetadata
            self.idCheckRequired = idCheckRequired
            self.idCheckRequiredMetadata = idCheckRequiredMetadata
            self.identityVerification = identityVerification
            self.identityVerificationMetadata = identityVerificationMetadata
            self.idfxKbaAuthenticationOverride = idfxKbaAuthenticationOverride
            self.idfxKbaAuthenticationOverrideMetadata = idfxKbaAuthenticationOverrideMetadata
            self.idfxPhoneAuthenticationOverride = idfxPhoneAuthenticationOverride
            self.idfxPhoneAuthenticationOverrideMetadata = idfxPhoneAuthenticationOverrideMetadata
            self.ignoreErrorIfAnchorTabNotFound = ignoreErrorIfAnchorTabNotFound
            self.ignoreErrorIfAnchorTabNotFoundMetadataEnabled = ignoreErrorIfAnchorTabNotFoundMetadataEnabled
            self.inPersonIdCheckQuestion = inPersonIdCheckQuestion
            self.inPersonIdCheckQuestionMetadata = inPersonIdCheckQuestionMetadata
            self.inPersonSigningEnabled = inPersonSigningEnabled
            self.inPersonSigningEnabledMetadata = inPersonSigningEnabledMetadata
            self.inSessionEnabled = inSessionEnabled
            self.inSessionEnabledMetadata = inSessionEnabledMetadata
            self.inSessionSuppressEmails = inSessionSuppressEmails
            self.inSessionSuppressEmailsMetadata = inSessionSuppressEmailsMetadata
            self.isConnectDocumentFieldsEnabled = isConnectDocumentFieldsEnabled
            self.isvEmbed = isvEmbed
            self.isvEmbedMetaData = isvEmbedMetaData
            self.isvOemEmbed = isvOemEmbed
            self.isvOemEmbedMetaData = isvOemEmbedMetaData
            self.linkedExternalPrimaryAccounts = linkedExternalPrimaryAccounts
            self.maestroPlanLevels = maestroPlanLevels
            self.maestroPlanLevelsMetadata = maestroPlanLevelsMetadata
            self.maximumSigningGroups = maximumSigningGroups
            self.maximumSigningGroupsMetadata = maximumSigningGroupsMetadata
            self.maximumUsersPerSigningGroup = maximumUsersPerSigningGroup
            self.maximumUsersPerSigningGroupMetadata = maximumUsersPerSigningGroupMetadata
            self.maxNumberOfCustomStamps = maxNumberOfCustomStamps
            self.mergeMixedModeResults = mergeMixedModeResults
            self.mergeMixedModeResultsMetadata = mergeMixedModeResultsMetadata
            self.mobileSessionTimeout = mobileSessionTimeout
            self.mobileSessionTimeoutMetadata = mobileSessionTimeoutMetadata
            self.numberOfActiveCustomStamps = numberOfActiveCustomStamps
            self.optInMobileSigningV02 = optInMobileSigningV02
            self.optInMobileSigningV02Metadata = optInMobileSigningV02Metadata
            self.optInUniversalSignatures = optInUniversalSignatures
            self.optOutAutoNavTextAndTabColorUpdates = optOutAutoNavTextAndTabColorUpdates
            self.optOutAutoNavTextAndTabColorUpdatesMetadata = optOutAutoNavTextAndTabColorUpdatesMetadata
            self.optOutNewPlatformSeal = optOutNewPlatformSeal
            self.optOutNewPlatformSealPlatformMetadata = optOutNewPlatformSealPlatformMetadata
            self.originalAccountSite = originalAccountSite
            self.participantCopyOptOut = participantCopyOptOut
            self.participantCopyOptOutMetadata = participantCopyOptOutMetadata
            self.pdfMaxChunkedUploadPartSize = pdfMaxChunkedUploadPartSize
            self.pdfMaxChunkedUploadPartSizeMetadata = pdfMaxChunkedUploadPartSizeMetadata
            self.pdfMaxChunkedUploadTotalSize = pdfMaxChunkedUploadTotalSize
            self.pdfMaxChunkedUploadTotalSizeMetadata = pdfMaxChunkedUploadTotalSizeMetadata
            self.pdfMaxIndividualUploadSize = pdfMaxIndividualUploadSize
            self.pdfMaxIndividualUploadSizeMetadata = pdfMaxIndividualUploadSizeMetadata
            self.phoneAuthRecipientMayProvidePhoneNumber = phoneAuthRecipientMayProvidePhoneNumber
            self.phoneAuthRecipientMayProvidePhoneNumberMetadata = phoneAuthRecipientMayProvidePhoneNumberMetadata
            self.pkiSignDownloadedPdfDocs = pkiSignDownloadedPdfDocs
            self.pkiSignDownloadedPdfDocsMetadata = pkiSignDownloadedPdfDocsMetadata
            self.readOnlyMode = readOnlyMode
            self.readOnlyModeMetadata = readOnlyModeMetadata
            self.recipientsCanSignOffline = recipientsCanSignOffline
            self.recipientsCanSignOfflineMetadata = recipientsCanSignOfflineMetadata
            self.recipientSigningAutoNavigationControl = recipientSigningAutoNavigationControl
            self.recipientSigningAutoNavigationControlMetadata = recipientSigningAutoNavigationControlMetadata
            self.recycleBinEnvelopeRetention = recycleBinEnvelopeRetention
            self.recycleBinEnvelopeRetentionMetadata = recycleBinEnvelopeRetentionMetadata
            self.require21CfRpt11Compliance = require21CfRpt11Compliance
            self.require21CfRpt11ComplianceMetadata = require21CfRpt11ComplianceMetadata
            self.requireDeclineReason = requireDeclineReason
            self.requireDeclineReasonMetadata = requireDeclineReasonMetadata
            self.requireExternalUserManagement = requireExternalUserManagement
            self.requireExternalUserManagementMetadata = requireExternalUserManagementMetadata
            self.requireSignerCertificateType = requireSignerCertificateType
            self.requireSignerCertificateTypeMetadata = requireSignerCertificateTypeMetadata
            self.rsaVeridAccountName = rsaVeridAccountName
            self.rsaVeridPassword = rsaVeridPassword
            self.rsaVeridRuleset = rsaVeridRuleset
            self.rsaVeridUserId = rsaVeridUserId
            self.selfSignedRecipientEmailDocument = selfSignedRecipientEmailDocument
            self.selfSignedRecipientEmailDocumentMetadata = selfSignedRecipientEmailDocumentMetadata
            self.selfSignedRecipientEmailDocumentUserOverride = selfSignedRecipientEmailDocumentUserOverride
            self.selfSignedRecipientEmailDocumentUserOverrideMetadata = selfSignedRecipientEmailDocumentUserOverrideMetadata
            self.senderCanSignInEachLocation = senderCanSignInEachLocation
            self.senderCanSignInEachLocationMetadata = senderCanSignInEachLocationMetadata
            self.senderMustAuthenticateSigning = senderMustAuthenticateSigning
            self.senderMustAuthenticateSigningMetadata = senderMustAuthenticateSigningMetadata
            self.sendingTagsFontColor = sendingTagsFontColor
            self.sendingTagsFontColorMetadata = sendingTagsFontColorMetadata
            self.sendingTagsFontName = sendingTagsFontName
            self.sendingTagsFontNameMetadata = sendingTagsFontNameMetadata
            self.sendingTagsFontSize = sendingTagsFontSize
            self.sendingTagsFontSizeMetadata = sendingTagsFontSizeMetadata
            self.sendLockoutRecipientNotification = sendLockoutRecipientNotification
            self.sendLockoutRecipientNotificationMetadata = sendLockoutRecipientNotificationMetadata
            self.sendToCertifiedDeliveryEnabled = sendToCertifiedDeliveryEnabled
            self.sendToCertifiedDeliveryEnabledMetadata = sendToCertifiedDeliveryEnabledMetadata
            self.sessionTimeout = sessionTimeout
            self.sessionTimeoutMetadata = sessionTimeoutMetadata
            self.setRecipEmailLang = setRecipEmailLang
            self.setRecipEmailLangMetadata = setRecipEmailLangMetadata
            self.setRecipSignLang = setRecipSignLang
            self.setRecipSignLangMetadata = setRecipSignLangMetadata
            self.sharedTemplateFolders = sharedTemplateFolders
            self.sharedTemplateFoldersMetadata = sharedTemplateFoldersMetadata
            self.showCompleteDialogInEmbeddedSession = showCompleteDialogInEmbeddedSession
            self.showCompleteDialogInEmbeddedSessionMetadata = showCompleteDialogInEmbeddedSessionMetadata
            self.showConditionalRoutingOnSend = showConditionalRoutingOnSend
            self.showConditionalRoutingOnSendMetadata = showConditionalRoutingOnSendMetadata
            self.showInitialConditionalFields = showInitialConditionalFields
            self.showInitialConditionalFieldsMetadata = showInitialConditionalFieldsMetadata
            self.showLocalizedWatermarks = showLocalizedWatermarks
            self.showLocalizedWatermarksMetadata = showLocalizedWatermarksMetadata
            self.showMaskedFieldsWhenDownloadingDocumentAsSender = showMaskedFieldsWhenDownloadingDocumentAsSender
            self.showMaskedFieldsWhenDownloadingDocumentAsSenderMetadata = showMaskedFieldsWhenDownloadingDocumentAsSenderMetadata
            self.showTutorials = showTutorials
            self.showTutorialsMetadata = showTutorialsMetadata
            self.signatureProviders = signatureProviders
            self.signatureProvidersMetadata = signatureProvidersMetadata
            self.signDateFormat = signDateFormat
            self.signDateFormatMetadata = signDateFormatMetadata
            self.signDateTimeAccountLanguageOverride = signDateTimeAccountLanguageOverride
            self.signDateTimeAccountLanguageOverrideMetadata = signDateTimeAccountLanguageOverrideMetadata
            self.signDateTimeAccountTimezoneOverride = signDateTimeAccountTimezoneOverride
            self.signDateTimeAccountTimezoneOverrideMetadata = signDateTimeAccountTimezoneOverrideMetadata
            self.signerAttachCertificateToEnvelopePdf = signerAttachCertificateToEnvelopePdf
            self.signerAttachCertificateToEnvelopePdfMetadata = signerAttachCertificateToEnvelopePdfMetadata
            self.signerAttachConcat = signerAttachConcat
            self.signerAttachConcatMetadata = signerAttachConcatMetadata
            self.signerCanCreateAccount = signerCanCreateAccount
            self.signerCanCreateAccountMetadata = signerCanCreateAccountMetadata
            self.signerCanSignOnMobile = signerCanSignOnMobile
            self.signerCanSignOnMobileMetadata = signerCanSignOnMobileMetadata
            self.signerInSessionUseEnvelopeCompleteEmail = signerInSessionUseEnvelopeCompleteEmail
            self.signerInSessionUseEnvelopeCompleteEmailMetadata = signerInSessionUseEnvelopeCompleteEmailMetadata
            self.signerLoginRequirements = signerLoginRequirements
            self.signerLoginRequirementsMetadata = signerLoginRequirementsMetadata
            self.signerMustHaveAccount = signerMustHaveAccount
            self.signerMustHaveAccountMetadata = signerMustHaveAccountMetadata
            self.signerMustLoginToSign = signerMustLoginToSign
            self.signerMustLoginToSignMetadata = signerMustLoginToSignMetadata
            self.signerShowSecureFieldInitialValues = signerShowSecureFieldInitialValues
            self.signerShowSecureFieldInitialValuesMetadata = signerShowSecureFieldInitialValuesMetadata
            self.signingSessionTimeout = signingSessionTimeout
            self.signingSessionTimeoutMetadata = signingSessionTimeoutMetadata
            self.signingUiVersion = signingUiVersion
            self.signingUiVersionMetadata = signingUiVersionMetadata
            self.signTimeFormat = signTimeFormat
            self.signTimeFormatMetadata = signTimeFormatMetadata
            self.signTimeShowAmPm = signTimeShowAmPm
            self.signTimeShowAmPmMetadata = signTimeShowAmPmMetadata
            self.simplifiedSendingEnabled = simplifiedSendingEnabled
            self.simplifiedSendingEnabledMetadata = simplifiedSendingEnabledMetadata
            self.singleSignOnEnabled = singleSignOnEnabled
            self.singleSignOnEnabledMetadata = singleSignOnEnabledMetadata
            self.skipAuthCompletedEnvelopes = skipAuthCompletedEnvelopes
            self.skipAuthCompletedEnvelopesMetadata = skipAuthCompletedEnvelopesMetadata
            self.socialIdRecipAuth = socialIdRecipAuth
            self.socialIdRecipAuthMetadata = socialIdRecipAuthMetadata
            self.specifyDocumentVisibility = specifyDocumentVisibility
            self.specifyDocumentVisibilityMetadata = specifyDocumentVisibilityMetadata
            self.startInAdvancedCorrect = startInAdvancedCorrect
            self.startInAdvancedCorrectMetadata = startInAdvancedCorrectMetadata
            self.supplementalDocumentsMustAccept = supplementalDocumentsMustAccept
            self.supplementalDocumentsMustAcceptMetadata = supplementalDocumentsMustAcceptMetadata
            self.supplementalDocumentsMustRead = supplementalDocumentsMustRead
            self.supplementalDocumentsMustReadMetadata = supplementalDocumentsMustReadMetadata
            self.supplementalDocumentsMustView = supplementalDocumentsMustView
            self.supplementalDocumentsMustViewMetadata = supplementalDocumentsMustViewMetadata
            self.suppressCertificateEnforcement = suppressCertificateEnforcement
            self.suppressCertificateEnforcementMetadata = suppressCertificateEnforcementMetadata
            self.tabAccountSettings = tabAccountSettings
            self.timezoneOffsetApi = timezoneOffsetApi
            self.timezoneOffsetApiMetadata = timezoneOffsetApiMetadata
            self.timezoneOffsetUi = timezoneOffsetUi
            self.timezoneOffsetUiMetadata = timezoneOffsetUiMetadata
            self.universalSignatureOptIn = universalSignatureOptIn
            self.universalSignatureSkipPlatformSignature = universalSignatureSkipPlatformSignature
            self.universalSignatureSkipPlatformSignatureMetadata = universalSignatureSkipPlatformSignatureMetadata
            self.useAccountLevelEmail = useAccountLevelEmail
            self.useAccountLevelEmailMetadata = useAccountLevelEmailMetadata
            self.useConsumerDisclosure = useConsumerDisclosure
            self.useConsumerDisclosureMetadata = useConsumerDisclosureMetadata
            self.useConsumerDisclosureWithinAccount = useConsumerDisclosureWithinAccount
            self.useConsumerDisclosureWithinAccountMetadata = useConsumerDisclosureWithinAccountMetadata
            self.useDerivedKeys = useDerivedKeys
            self.useDerivedKeysMetadata = useDerivedKeysMetadata
            self.useDocuSignExpressSignerCertificate = useDocuSignExpressSignerCertificate
            self.useDocuSignExpressSignerCertificateMetadata = useDocuSignExpressSignerCertificateMetadata
            self.useEnvelopeSearchMixedMode = useEnvelopeSearchMixedMode
            self.useEnvelopeSearchMixedModeMetadata = useEnvelopeSearchMixedModeMetadata
            self.useMultiAppGroupsData = useMultiAppGroupsData
            self.useMultiAppGroupsDataMetadata = useMultiAppGroupsDataMetadata
            self.useNewBlobForPdf = useNewBlobForPdf
            self.useNewBlobForPdfMetadata = useNewBlobForPdfMetadata
            self.useNewEnvelopeSearch = useNewEnvelopeSearch
            self.useNewEnvelopeSearchMetadata = useNewEnvelopeSearchMetadata
            self.useNewEnvelopeSearchOnlyWhenSearchingAfterDate = useNewEnvelopeSearchOnlyWhenSearchingAfterDate
            self.useNewEnvelopeSearchOnlyWhenSearchingAfterDateMetadata = useNewEnvelopeSearchOnlyWhenSearchingAfterDateMetadata
            self.useNewEnvelopeSearchOnlyWithSearchTerm = useNewEnvelopeSearchOnlyWithSearchTerm
            self.useNewEnvelopeSearchOnlyWithSearchTermMetadata = useNewEnvelopeSearchOnlyWithSearchTermMetadata
            self.useSafeSignerCertificates = useSafeSignerCertificates
            self.useSafeSignerCertificatesMetadata = useSafeSignerCertificatesMetadata
            self.usesApi = usesApi
            self.usesApiMetadata = usesApiMetadata
            self.useSignatureProviderPlatform = useSignatureProviderPlatform
            self.useSignatureProviderPlatformMetadata = useSignatureProviderPlatformMetadata
            self.useSmartContractsV1 = useSmartContractsV1
            self.validationsAllowed = validationsAllowed
            self.validationsAllowedMetadata = validationsAllowedMetadata
            self.validationsBrand = validationsBrand
            self.validationsBrandMetadata = validationsBrandMetadata
            self.validationsCadence = validationsCadence
            self.validationsCadenceMetadata = validationsCadenceMetadata
            self.validationsEnabled = validationsEnabled
            self.validationsEnabledMetadata = validationsEnabledMetadata
            self.validationsReport = validationsReport
            self.validationsReportMetadata = validationsReportMetadata
            self.waterMarkEnabled = waterMarkEnabled
            self.waterMarkEnabledMetadata = waterMarkEnabledMetadata
            self.writeReminderToEnvelopeHistory = writeReminderToEnvelopeHistory
            self.writeReminderToEnvelopeHistoryMetadata = writeReminderToEnvelopeHistoryMetadata
            self.wurflMinAllowableScreenSize = wurflMinAllowableScreenSize
            self.wurflMinAllowableScreenSizeMetadata = wurflMinAllowableScreenSizeMetadata
        }
    }
}
