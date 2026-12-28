import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3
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

extension DocusignEsignatureContracts3.Accounts.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, userId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserSettingsInformation
            func update(
                accountId: String,
                userId: String,
                _ query: DocusignEsignatureContracts3.Accounts.Users.Settings.Request.UpdateQuery,
                _ request: DocusignEsignatureContracts3.Accounts.Users.Settings.Request.Update
            ) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Settings: HTTP.Interface {}

extension DocusignEsignatureContracts3.Accounts.Users.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "settings"
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Settings.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "settings"
        HTTP.Query.form(DocusignEsignatureContracts3.Accounts.Users.Settings.Request.UpdateQuery.self)
        HTTP.Body.json(DocusignEsignatureContracts3.Accounts.Users.Settings.Request.Update.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Settings {
    public enum Request {}
}

extension DocusignEsignatureContracts3.Accounts.Users.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var allowAllLanguages: String?

        public init(allowAllLanguages: String? = nil) {
            self.allowAllLanguages = allowAllLanguages
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("accountAgreementsAccessType")
        public var accountAgreementsAccessType: String?
        @Named("accountAgreementsAccessTypeMetadata")
        public var accountAgreementsAccessTypeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("accountManagementGranular")
        public var accountManagementGranular: Docusign.Esignature.UserAccountManagementGranularInformation?
        @Named("adminOnly")
        public var adminOnly: String?
        @Named("adminOnlyMetadata")
        public var adminOnlyMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowAccessToAllAccountAgreements")
        public var allowAccessToAllAccountAgreements: String?
        @Named("allowAccessToAllAccountAgreementsMetadata")
        public var allowAccessToAllAccountAgreementsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowAutoTagging")
        public var allowAutoTagging: String?
        @Named("allowedDocumentTemplateLibraryAccess")
        public var allowedDocumentTemplateLibraryAccess: String?
        @Named("allowedDocumentTemplateLibraryAccessMetadata")
        public var allowedDocumentTemplateLibraryAccessMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowedOrchestrationAccess")
        public var allowedOrchestrationAccess: String?
        @Named("allowedOrchestrationAccessMetadata")
        public var allowedOrchestrationAccessMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowEnvelopeTransferTo")
        public var allowEnvelopeTransferTo: String?
        @Named("allowEnvelopeTransferToMetadata")
        public var allowEnvelopeTransferToMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowEsealRecipients")
        public var allowEsealRecipients: String?
        @Named("allowEsealRecipientsMetadata")
        public var allowEsealRecipientsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowPowerFormsAdminToAccessAllPowerFormEnvelope")
        public var allowPowerFormsAdminToAccessAllPowerFormEnvelope: String?
        @Named("allowPowerFormsAdminToAccessAllPowerFormEnvelopeMetadata")
        public var allowPowerFormsAdminToAccessAllPowerFormEnvelopeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowRecipientLanguageSelection")
        public var allowRecipientLanguageSelection: String?
        @Named("allowRecipientLanguageSelectionMetadata")
        public var allowRecipientLanguageSelectionMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowSendOnBehalfOf")
        public var allowSendOnBehalfOf: String?
        @Named("allowSendOnBehalfOfMetadata")
        public var allowSendOnBehalfOfMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowSupplementalDocuments")
        public var allowSupplementalDocuments: String?
        @Named("allowSupplementalDocumentsMetadata")
        public var allowSupplementalDocumentsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowTransactions")
        public var allowTransactions: String?
        @Named("allowTransactionsMetadata")
        public var allowTransactionsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("anchorTagVersionedPlacementEnabled")
        public var anchorTagVersionedPlacementEnabled: String?
        @Named("apiAccountWideAccess")
        public var apiAccountWideAccess: String?
        @Named("apiAccountWideAccessMetadata")
        public var apiAccountWideAccessMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("apiCanExportAC")
        public var apiCanExportAc: String?
        @Named("apiCanExportACMetadata")
        public var apiCanExportAcMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("bulkSend")
        public var bulkSend: String?
        @Named("bulkSendMetadata")
        public var bulkSendMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canBulkUploadAgreements")
        public var canBulkUploadAgreements: String?
        @Named("canBulkUploadAgreementsMetadata")
        public var canBulkUploadAgreementsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canChargeAccount")
        public var canChargeAccount: String?
        @Named("canChargeAccountMetadata")
        public var canChargeAccountMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canCreateTransaction")
        public var canCreateTransaction: String?
        @Named("canCreateTransactionMetadata")
        public var canCreateTransactionMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canDeleteDocumentsInTransaction")
        public var canDeleteDocumentsInTransaction: String?
        @Named("canDeleteDocumentsInTransactionMetadata")
        public var canDeleteDocumentsInTransactionMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canDeleteTransaction")
        public var canDeleteTransaction: String?
        @Named("canDeleteTransactionMetadata")
        public var canDeleteTransactionMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canEditSharedAddressbook")
        public var canEditSharedAddressbook: String?
        @Named("canEditSharedAddressbookMetadata")
        public var canEditSharedAddressbookMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canLockEnvelopes")
        public var canLockEnvelopes: String?
        @Named("canLockEnvelopesMetadata")
        public var canLockEnvelopesMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canManageAccount")
        public var canManageAccount: String?
        @Named("canManageAccountMetadata")
        public var canManageAccountMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canManageAgreementParties")
        public var canManageAgreementParties: String?
        @Named("canManageAgreementPartiesMetadata")
        public var canManageAgreementPartiesMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canManageDistributor")
        public var canManageDistributor: String?
        @Named("canManageDistributorMetadata")
        public var canManageDistributorMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canManageTemplates")
        public var canManageTemplates: String?
        @Named("canManageTemplatesMetadata")
        public var canManageTemplatesMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canSendAPIRequests")
        public var canSendApiRequests: String?
        @Named("canSendAPIRequestsMetadata")
        public var canSendApiRequestsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canSendEnvelope")
        public var canSendEnvelope: String?
        @Named("canSendEnvelopeMetadata")
        public var canSendEnvelopeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canSendEnvelopesViaSMS")
        public var canSendEnvelopesViaSms: String?
        @Named("canSendEnvelopesViaSMSMetadata")
        public var canSendEnvelopesViaSmsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canSignEnvelope")
        public var canSignEnvelope: String?
        @Named("canSignEnvelopeMetadata")
        public var canSignEnvelopeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canUseScratchpad")
        public var canUseScratchpad: String?
        @Named("canUseScratchpadMetadata")
        public var canUseScratchpadMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canUseSmartContracts")
        public var canUseSmartContracts: String?
        @Named("canUseSmartContractsMetadata")
        public var canUseSmartContractsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("disableDocumentUpload")
        public var disableDocumentUpload: String?
        @Named("disableDocumentUploadMetadata")
        public var disableDocumentUploadMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("disableOtherActions")
        public var disableOtherActions: String?
        @Named("disableOtherActionsMetadata")
        public var disableOtherActionsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableDSPro")
        public var enableDsPro: String?
        @Named("enableDSProMetadata")
        public var enableDsProMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableKeyTermsSuggestionsByDocumentType")
        public var enableKeyTermsSuggestionsByDocumentType: String?
        @Named("enableKeyTermsSuggestionsByDocumentTypeMetadata")
        public var enableKeyTermsSuggestionsByDocumentTypeMetadata: Docusign.Esignature.SettingsMetadata?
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
        @Named("enableSignOnPaperOverride")
        public var enableSignOnPaperOverride: String?
        @Named("enableSignOnPaperOverrideMetadata")
        public var enableSignOnPaperOverrideMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableTransactionPoint")
        public var enableTransactionPoint: String?
        @Named("enableTransactionPointMetadata")
        public var enableTransactionPointMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableVaulting")
        public var enableVaulting: String?
        @Named("enableVaultingMetadata")
        public var enableVaultingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("expressSendOnly")
        public var expressSendOnly: String?
        @Named("isManagedByScim")
        public var isManagedByScim: String?
        @Named("isManagedByScimMetadata")
        public var isManagedByScimMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("isMembershipManagedByScim")
        public var isMembershipManagedByScim: String?
        @Named("isMembershipManagedByScimMetadata")
        public var isMembershipManagedByScimMetadata: Docusign.Esignature.SettingsMetadata?
        public var locale: String?
        @Named("localeMetadata")
        public var localeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("localePolicy")
        public var localePolicy: Docusign.Esignature.LocalePolicy?
        @Named("manageClickwrapsMode")
        public var manageClickwrapsMode: String?
        @Named("manageClickwrapsModeMetadata")
        public var manageClickwrapsModeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("modifiedBy")
        public var modifiedBy: String?
        @Named("modifiedByMetadata")
        public var modifiedByMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("modifiedDate")
        public var modifiedDate: String?
        @Named("modifiedDateMetadata")
        public var modifiedDateMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("modifiedPage")
        public var modifiedPage: String?
        @Named("modifiedPageMetadata")
        public var modifiedPageMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("newSendUI")
        public var newSendUi: String?
        @Named("newSendUIMetadata")
        public var newSendUiMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("powerFormMode")
        public var powerFormMode: String?
        @Named("powerFormModeMetadata")
        public var powerFormModeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("recipientViewedNotification")
        public var recipientViewedNotification: String?
        @Named("recipientViewedNotificationMetadata")
        public var recipientViewedNotificationMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("sealIdentifiers")
        public var sealIdentifiers: [Docusign.Esignature.SealIdentifier]?
        @Named("selfSignedRecipientEmailDocument")
        public var selfSignedRecipientEmailDocument: String?
        @Named("selfSignedRecipientEmailDocumentMetadata")
        public var selfSignedRecipientEmailDocumentMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("senderEmailNotifications")
        public var senderEmailNotifications: Docusign.Esignature.SenderEmailNotifications?
        @Named("signerEmailNotifications")
        public var signerEmailNotifications: Docusign.Esignature.SignerEmailNotifications?
        @Named("supplementalDocumentIncludeInDownload")
        public var supplementalDocumentIncludeInDownload: String?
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
        @Named("templateActiveCreation")
        public var templateActiveCreation: String?
        @Named("templateActiveCreationMetadata")
        public var templateActiveCreationMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("templateApplyNotify")
        public var templateApplyNotify: String?
        @Named("templateApplyNotifyMetadata")
        public var templateApplyNotifyMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("templateAutoMatching")
        public var templateAutoMatching: String?
        @Named("templateAutoMatchingMetadata")
        public var templateAutoMatchingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("templateMatchingSensitivity")
        public var templateMatchingSensitivity: String?
        @Named("templateMatchingSensitivityMetadata")
        public var templateMatchingSensitivityMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("templatePageLevelMatching")
        public var templatePageLevelMatching: String?
        @Named("templatePageLevelMatchingMetadata")
        public var templatePageLevelMatchingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("timezoneDST")
        public var timezoneDst: String?
        @Named("timezoneDSTMetadata")
        public var timezoneDstMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("timezoneMask")
        public var timezoneMask: String?
        @Named("timezoneMaskMetadata")
        public var timezoneMaskMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("timezoneOffset")
        public var timezoneOffset: String?
        @Named("timezoneOffsetMetadata")
        public var timezoneOffsetMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("timezoneSendingPref")
        public var timezoneSendingPref: String?
        @Named("timezoneSendingPrefMetadata")
        public var timezoneSendingPrefMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("timezoneSigningPref")
        public var timezoneSigningPref: String?
        @Named("timezoneSigningPrefMetadata")
        public var timezoneSigningPrefMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("transactionPointSiteNameURL")
        public var transactionPointSiteNameUrl: String?
        @Named("transactionPointSiteNameURLMetadata")
        public var transactionPointSiteNameUrlMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("transactionPointUserName")
        public var transactionPointUserName: String?
        @Named("transactionPointUserNameMetadata")
        public var transactionPointUserNameMetadata: Docusign.Esignature.SettingsMetadata?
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
            accountManagementGranular: Docusign.Esignature.UserAccountManagementGranularInformation? = nil,
            adminOnly: String? = nil,
            adminOnlyMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowAccessToAllAccountAgreements: String? = nil,
            allowAccessToAllAccountAgreementsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowAutoTagging: String? = nil,
            allowedDocumentTemplateLibraryAccess: String? = nil,
            allowedDocumentTemplateLibraryAccessMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowedOrchestrationAccess: String? = nil,
            allowedOrchestrationAccessMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowEnvelopeTransferTo: String? = nil,
            allowEnvelopeTransferToMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowEsealRecipients: String? = nil,
            allowEsealRecipientsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowPowerFormsAdminToAccessAllPowerFormEnvelope: String? = nil,
            allowPowerFormsAdminToAccessAllPowerFormEnvelopeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowRecipientLanguageSelection: String? = nil,
            allowRecipientLanguageSelectionMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowSendOnBehalfOf: String? = nil,
            allowSendOnBehalfOfMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowSupplementalDocuments: String? = nil,
            allowSupplementalDocumentsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowTransactions: String? = nil,
            allowTransactionsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            anchorTagVersionedPlacementEnabled: String? = nil,
            apiAccountWideAccess: String? = nil,
            apiAccountWideAccessMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            apiCanExportAc: String? = nil,
            apiCanExportAcMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            bulkSend: String? = nil,
            bulkSendMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canBulkUploadAgreements: String? = nil,
            canBulkUploadAgreementsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canChargeAccount: String? = nil,
            canChargeAccountMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canCreateTransaction: String? = nil,
            canCreateTransactionMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canDeleteDocumentsInTransaction: String? = nil,
            canDeleteDocumentsInTransactionMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canDeleteTransaction: String? = nil,
            canDeleteTransactionMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canEditSharedAddressbook: String? = nil,
            canEditSharedAddressbookMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canLockEnvelopes: String? = nil,
            canLockEnvelopesMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canManageAccount: String? = nil,
            canManageAccountMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canManageAgreementParties: String? = nil,
            canManageAgreementPartiesMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canManageDistributor: String? = nil,
            canManageDistributorMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canManageTemplates: String? = nil,
            canManageTemplatesMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canSendApiRequests: String? = nil,
            canSendApiRequestsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canSendEnvelope: String? = nil,
            canSendEnvelopeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canSendEnvelopesViaSms: String? = nil,
            canSendEnvelopesViaSmsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canSignEnvelope: String? = nil,
            canSignEnvelopeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canUseScratchpad: String? = nil,
            canUseScratchpadMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canUseSmartContracts: String? = nil,
            canUseSmartContractsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            disableDocumentUpload: String? = nil,
            disableDocumentUploadMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            disableOtherActions: String? = nil,
            disableOtherActionsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableDsPro: String? = nil,
            enableDsProMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableKeyTermsSuggestionsByDocumentType: String? = nil,
            enableKeyTermsSuggestionsByDocumentTypeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSequentialSigningApi: String? = nil,
            enableSequentialSigningApiMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSequentialSigningUi: String? = nil,
            enableSequentialSigningUiMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSignerAttachments: String? = nil,
            enableSignerAttachmentsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableSignOnPaperOverride: String? = nil,
            enableSignOnPaperOverrideMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableTransactionPoint: String? = nil,
            enableTransactionPointMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableVaulting: String? = nil,
            enableVaultingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            expressSendOnly: String? = nil,
            isManagedByScim: String? = nil,
            isManagedByScimMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            isMembershipManagedByScim: String? = nil,
            isMembershipManagedByScimMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            locale: String? = nil,
            localeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            localePolicy: Docusign.Esignature.LocalePolicy? = nil,
            manageClickwrapsMode: String? = nil,
            manageClickwrapsModeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            modifiedBy: String? = nil,
            modifiedByMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            modifiedDate: String? = nil,
            modifiedDateMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            modifiedPage: String? = nil,
            modifiedPageMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            newSendUi: String? = nil,
            newSendUiMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            powerFormMode: String? = nil,
            powerFormModeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            recipientViewedNotification: String? = nil,
            recipientViewedNotificationMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            sealIdentifiers: [Docusign.Esignature.SealIdentifier]? = nil,
            selfSignedRecipientEmailDocument: String? = nil,
            selfSignedRecipientEmailDocumentMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            senderEmailNotifications: Docusign.Esignature.SenderEmailNotifications? = nil,
            signerEmailNotifications: Docusign.Esignature.SignerEmailNotifications? = nil,
            supplementalDocumentIncludeInDownload: String? = nil,
            supplementalDocumentsMustAccept: String? = nil,
            supplementalDocumentsMustAcceptMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            supplementalDocumentsMustRead: String? = nil,
            supplementalDocumentsMustReadMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            supplementalDocumentsMustView: String? = nil,
            supplementalDocumentsMustViewMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            templateActiveCreation: String? = nil,
            templateActiveCreationMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            templateApplyNotify: String? = nil,
            templateApplyNotifyMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            templateAutoMatching: String? = nil,
            templateAutoMatchingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            templateMatchingSensitivity: String? = nil,
            templateMatchingSensitivityMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            templatePageLevelMatching: String? = nil,
            templatePageLevelMatchingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            timezoneDst: String? = nil,
            timezoneDstMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            timezoneMask: String? = nil,
            timezoneMaskMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            timezoneOffset: String? = nil,
            timezoneOffsetMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            timezoneSendingPref: String? = nil,
            timezoneSendingPrefMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            timezoneSigningPref: String? = nil,
            timezoneSigningPrefMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            transactionPointSiteNameUrl: String? = nil,
            transactionPointSiteNameUrlMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            transactionPointUserName: String? = nil,
            transactionPointUserNameMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            vaultingMode: String? = nil,
            vaultingModeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            webForms: String? = nil,
            webFormsMetadata: Docusign.Esignature.SettingsMetadata? = nil
        ) {
            self.accountAgreementsAccessType = accountAgreementsAccessType
            self.accountAgreementsAccessTypeMetadata = accountAgreementsAccessTypeMetadata
            self.accountManagementGranular = accountManagementGranular
            self.adminOnly = adminOnly
            self.adminOnlyMetadata = adminOnlyMetadata
            self.allowAccessToAllAccountAgreements = allowAccessToAllAccountAgreements
            self.allowAccessToAllAccountAgreementsMetadata = allowAccessToAllAccountAgreementsMetadata
            self.allowAutoTagging = allowAutoTagging
            self.allowedDocumentTemplateLibraryAccess = allowedDocumentTemplateLibraryAccess
            self.allowedDocumentTemplateLibraryAccessMetadata = allowedDocumentTemplateLibraryAccessMetadata
            self.allowedOrchestrationAccess = allowedOrchestrationAccess
            self.allowedOrchestrationAccessMetadata = allowedOrchestrationAccessMetadata
            self.allowEnvelopeTransferTo = allowEnvelopeTransferTo
            self.allowEnvelopeTransferToMetadata = allowEnvelopeTransferToMetadata
            self.allowEsealRecipients = allowEsealRecipients
            self.allowEsealRecipientsMetadata = allowEsealRecipientsMetadata
            self.allowPowerFormsAdminToAccessAllPowerFormEnvelope = allowPowerFormsAdminToAccessAllPowerFormEnvelope
            self.allowPowerFormsAdminToAccessAllPowerFormEnvelopeMetadata = allowPowerFormsAdminToAccessAllPowerFormEnvelopeMetadata
            self.allowRecipientLanguageSelection = allowRecipientLanguageSelection
            self.allowRecipientLanguageSelectionMetadata = allowRecipientLanguageSelectionMetadata
            self.allowSendOnBehalfOf = allowSendOnBehalfOf
            self.allowSendOnBehalfOfMetadata = allowSendOnBehalfOfMetadata
            self.allowSupplementalDocuments = allowSupplementalDocuments
            self.allowSupplementalDocumentsMetadata = allowSupplementalDocumentsMetadata
            self.allowTransactions = allowTransactions
            self.allowTransactionsMetadata = allowTransactionsMetadata
            self.anchorTagVersionedPlacementEnabled = anchorTagVersionedPlacementEnabled
            self.apiAccountWideAccess = apiAccountWideAccess
            self.apiAccountWideAccessMetadata = apiAccountWideAccessMetadata
            self.apiCanExportAc = apiCanExportAc
            self.apiCanExportAcMetadata = apiCanExportAcMetadata
            self.bulkSend = bulkSend
            self.bulkSendMetadata = bulkSendMetadata
            self.canBulkUploadAgreements = canBulkUploadAgreements
            self.canBulkUploadAgreementsMetadata = canBulkUploadAgreementsMetadata
            self.canChargeAccount = canChargeAccount
            self.canChargeAccountMetadata = canChargeAccountMetadata
            self.canCreateTransaction = canCreateTransaction
            self.canCreateTransactionMetadata = canCreateTransactionMetadata
            self.canDeleteDocumentsInTransaction = canDeleteDocumentsInTransaction
            self.canDeleteDocumentsInTransactionMetadata = canDeleteDocumentsInTransactionMetadata
            self.canDeleteTransaction = canDeleteTransaction
            self.canDeleteTransactionMetadata = canDeleteTransactionMetadata
            self.canEditSharedAddressbook = canEditSharedAddressbook
            self.canEditSharedAddressbookMetadata = canEditSharedAddressbookMetadata
            self.canLockEnvelopes = canLockEnvelopes
            self.canLockEnvelopesMetadata = canLockEnvelopesMetadata
            self.canManageAccount = canManageAccount
            self.canManageAccountMetadata = canManageAccountMetadata
            self.canManageAgreementParties = canManageAgreementParties
            self.canManageAgreementPartiesMetadata = canManageAgreementPartiesMetadata
            self.canManageDistributor = canManageDistributor
            self.canManageDistributorMetadata = canManageDistributorMetadata
            self.canManageTemplates = canManageTemplates
            self.canManageTemplatesMetadata = canManageTemplatesMetadata
            self.canSendApiRequests = canSendApiRequests
            self.canSendApiRequestsMetadata = canSendApiRequestsMetadata
            self.canSendEnvelope = canSendEnvelope
            self.canSendEnvelopeMetadata = canSendEnvelopeMetadata
            self.canSendEnvelopesViaSms = canSendEnvelopesViaSms
            self.canSendEnvelopesViaSmsMetadata = canSendEnvelopesViaSmsMetadata
            self.canSignEnvelope = canSignEnvelope
            self.canSignEnvelopeMetadata = canSignEnvelopeMetadata
            self.canUseScratchpad = canUseScratchpad
            self.canUseScratchpadMetadata = canUseScratchpadMetadata
            self.canUseSmartContracts = canUseSmartContracts
            self.canUseSmartContractsMetadata = canUseSmartContractsMetadata
            self.disableDocumentUpload = disableDocumentUpload
            self.disableDocumentUploadMetadata = disableDocumentUploadMetadata
            self.disableOtherActions = disableOtherActions
            self.disableOtherActionsMetadata = disableOtherActionsMetadata
            self.enableDsPro = enableDsPro
            self.enableDsProMetadata = enableDsProMetadata
            self.enableKeyTermsSuggestionsByDocumentType = enableKeyTermsSuggestionsByDocumentType
            self.enableKeyTermsSuggestionsByDocumentTypeMetadata = enableKeyTermsSuggestionsByDocumentTypeMetadata
            self.enableSequentialSigningApi = enableSequentialSigningApi
            self.enableSequentialSigningApiMetadata = enableSequentialSigningApiMetadata
            self.enableSequentialSigningUi = enableSequentialSigningUi
            self.enableSequentialSigningUiMetadata = enableSequentialSigningUiMetadata
            self.enableSignerAttachments = enableSignerAttachments
            self.enableSignerAttachmentsMetadata = enableSignerAttachmentsMetadata
            self.enableSignOnPaperOverride = enableSignOnPaperOverride
            self.enableSignOnPaperOverrideMetadata = enableSignOnPaperOverrideMetadata
            self.enableTransactionPoint = enableTransactionPoint
            self.enableTransactionPointMetadata = enableTransactionPointMetadata
            self.enableVaulting = enableVaulting
            self.enableVaultingMetadata = enableVaultingMetadata
            self.expressSendOnly = expressSendOnly
            self.isManagedByScim = isManagedByScim
            self.isManagedByScimMetadata = isManagedByScimMetadata
            self.isMembershipManagedByScim = isMembershipManagedByScim
            self.isMembershipManagedByScimMetadata = isMembershipManagedByScimMetadata
            self.locale = locale
            self.localeMetadata = localeMetadata
            self.localePolicy = localePolicy
            self.manageClickwrapsMode = manageClickwrapsMode
            self.manageClickwrapsModeMetadata = manageClickwrapsModeMetadata
            self.modifiedBy = modifiedBy
            self.modifiedByMetadata = modifiedByMetadata
            self.modifiedDate = modifiedDate
            self.modifiedDateMetadata = modifiedDateMetadata
            self.modifiedPage = modifiedPage
            self.modifiedPageMetadata = modifiedPageMetadata
            self.newSendUi = newSendUi
            self.newSendUiMetadata = newSendUiMetadata
            self.powerFormMode = powerFormMode
            self.powerFormModeMetadata = powerFormModeMetadata
            self.recipientViewedNotification = recipientViewedNotification
            self.recipientViewedNotificationMetadata = recipientViewedNotificationMetadata
            self.sealIdentifiers = sealIdentifiers
            self.selfSignedRecipientEmailDocument = selfSignedRecipientEmailDocument
            self.selfSignedRecipientEmailDocumentMetadata = selfSignedRecipientEmailDocumentMetadata
            self.senderEmailNotifications = senderEmailNotifications
            self.signerEmailNotifications = signerEmailNotifications
            self.supplementalDocumentIncludeInDownload = supplementalDocumentIncludeInDownload
            self.supplementalDocumentsMustAccept = supplementalDocumentsMustAccept
            self.supplementalDocumentsMustAcceptMetadata = supplementalDocumentsMustAcceptMetadata
            self.supplementalDocumentsMustRead = supplementalDocumentsMustRead
            self.supplementalDocumentsMustReadMetadata = supplementalDocumentsMustReadMetadata
            self.supplementalDocumentsMustView = supplementalDocumentsMustView
            self.supplementalDocumentsMustViewMetadata = supplementalDocumentsMustViewMetadata
            self.templateActiveCreation = templateActiveCreation
            self.templateActiveCreationMetadata = templateActiveCreationMetadata
            self.templateApplyNotify = templateApplyNotify
            self.templateApplyNotifyMetadata = templateApplyNotifyMetadata
            self.templateAutoMatching = templateAutoMatching
            self.templateAutoMatchingMetadata = templateAutoMatchingMetadata
            self.templateMatchingSensitivity = templateMatchingSensitivity
            self.templateMatchingSensitivityMetadata = templateMatchingSensitivityMetadata
            self.templatePageLevelMatching = templatePageLevelMatching
            self.templatePageLevelMatchingMetadata = templatePageLevelMatchingMetadata
            self.timezoneDst = timezoneDst
            self.timezoneDstMetadata = timezoneDstMetadata
            self.timezoneMask = timezoneMask
            self.timezoneMaskMetadata = timezoneMaskMetadata
            self.timezoneOffset = timezoneOffset
            self.timezoneOffsetMetadata = timezoneOffsetMetadata
            self.timezoneSendingPref = timezoneSendingPref
            self.timezoneSendingPrefMetadata = timezoneSendingPrefMetadata
            self.timezoneSigningPref = timezoneSigningPref
            self.timezoneSigningPrefMetadata = timezoneSigningPrefMetadata
            self.transactionPointSiteNameUrl = transactionPointSiteNameUrl
            self.transactionPointSiteNameUrlMetadata = transactionPointSiteNameUrlMetadata
            self.transactionPointUserName = transactionPointUserName
            self.transactionPointUserNameMetadata = transactionPointUserNameMetadata
            self.vaultingMode = vaultingMode
            self.vaultingModeMetadata = vaultingModeMetadata
            self.webForms = webForms
            self.webFormsMetadata = webFormsMetadata
        }
    }
}
