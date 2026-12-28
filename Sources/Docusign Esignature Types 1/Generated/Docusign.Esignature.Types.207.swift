import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountManagementGranular: Hashable, Sendable, JSON.Coded {
        @Named("allowManageAccountSecuritySettings")
        public var allowManageAccountSecuritySettings: String?
        @Named("allowManageAccountSecuritySettingsMetadata")
        public var allowManageAccountSecuritySettingsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowManageAccountSettings")
        public var allowManageAccountSettings: String?
        @Named("allowManageAccountSettingsMetadata")
        public var allowManageAccountSettingsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowManageAdmins")
        public var allowManageAdmins: String?
        @Named("allowManageAdminsMetadata")
        public var allowManageAdminsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowManageConnect")
        public var allowManageConnect: String?
        @Named("allowManageConnectMetadata")
        public var allowManageConnectMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowManageDocumentRetention")
        public var allowManageDocumentRetention: String?
        @Named("allowManageDocumentRetentionMetadata")
        public var allowManageDocumentRetentionMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowManageEnvelopeTransfer")
        public var allowManageEnvelopeTransfer: String?
        @Named("allowManageEnvelopeTransferMetadata")
        public var allowManageEnvelopeTransferMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowManageGroupsButNotUsers")
        public var allowManageGroupsButNotUsers: String?
        @Named("allowManageGroupsButNotUsersMetadata")
        public var allowManageGroupsButNotUsersMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowManageJointAgreements")
        public var allowManageJointAgreements: String?
        @Named("allowManageJointAgreementsMetadata")
        public var allowManageJointAgreementsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowManageReporting")
        public var allowManageReporting: String?
        @Named("allowManageReportingMetadata")
        public var allowManageReportingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowManageSharing")
        public var allowManageSharing: String?
        @Named("allowManageSharingMetadata")
        public var allowManageSharingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowManageSigningGroups")
        public var allowManageSigningGroups: String?
        @Named("allowManageSigningGroupsMetadata")
        public var allowManageSigningGroupsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowManageStamps")
        public var allowManageStamps: String?
        @Named("allowManageStampsMetadata")
        public var allowManageStampsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowManageUsers")
        public var allowManageUsers: String?
        @Named("allowManageUsersMetadata")
        public var allowManageUsersMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowViewUsers")
        public var allowViewUsers: String?

        @inline(never)
        public init(
            allowManageAccountSecuritySettings: String? = nil,
            allowManageAccountSecuritySettingsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowManageAccountSettings: String? = nil,
            allowManageAccountSettingsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowManageAdmins: String? = nil,
            allowManageAdminsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowManageConnect: String? = nil,
            allowManageConnectMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowManageDocumentRetention: String? = nil,
            allowManageDocumentRetentionMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowManageEnvelopeTransfer: String? = nil,
            allowManageEnvelopeTransferMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowManageGroupsButNotUsers: String? = nil,
            allowManageGroupsButNotUsersMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowManageJointAgreements: String? = nil,
            allowManageJointAgreementsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowManageReporting: String? = nil,
            allowManageReportingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowManageSharing: String? = nil,
            allowManageSharingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowManageSigningGroups: String? = nil,
            allowManageSigningGroupsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowManageStamps: String? = nil,
            allowManageStampsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowManageUsers: String? = nil,
            allowManageUsersMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowViewUsers: String? = nil
        ) {
            self.allowManageAccountSecuritySettings = allowManageAccountSecuritySettings
            self.allowManageAccountSecuritySettingsMetadata = allowManageAccountSecuritySettingsMetadata
            self.allowManageAccountSettings = allowManageAccountSettings
            self.allowManageAccountSettingsMetadata = allowManageAccountSettingsMetadata
            self.allowManageAdmins = allowManageAdmins
            self.allowManageAdminsMetadata = allowManageAdminsMetadata
            self.allowManageConnect = allowManageConnect
            self.allowManageConnectMetadata = allowManageConnectMetadata
            self.allowManageDocumentRetention = allowManageDocumentRetention
            self.allowManageDocumentRetentionMetadata = allowManageDocumentRetentionMetadata
            self.allowManageEnvelopeTransfer = allowManageEnvelopeTransfer
            self.allowManageEnvelopeTransferMetadata = allowManageEnvelopeTransferMetadata
            self.allowManageGroupsButNotUsers = allowManageGroupsButNotUsers
            self.allowManageGroupsButNotUsersMetadata = allowManageGroupsButNotUsersMetadata
            self.allowManageJointAgreements = allowManageJointAgreements
            self.allowManageJointAgreementsMetadata = allowManageJointAgreementsMetadata
            self.allowManageReporting = allowManageReporting
            self.allowManageReportingMetadata = allowManageReportingMetadata
            self.allowManageSharing = allowManageSharing
            self.allowManageSharingMetadata = allowManageSharingMetadata
            self.allowManageSigningGroups = allowManageSigningGroups
            self.allowManageSigningGroupsMetadata = allowManageSigningGroupsMetadata
            self.allowManageStamps = allowManageStamps
            self.allowManageStampsMetadata = allowManageStampsMetadata
            self.allowManageUsers = allowManageUsers
            self.allowManageUsersMetadata = allowManageUsersMetadata
            self.allowViewUsers = allowViewUsers
        }
    }
}
