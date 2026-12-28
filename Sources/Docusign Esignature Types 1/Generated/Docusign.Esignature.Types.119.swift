import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAccountManagementGranularInformation: Hashable, Sendable, JSON.Coded {
        @Named("canManageAccountSecuritySettings")
        public var canManageAccountSecuritySettings: String?
        @Named("canManageAccountSecuritySettingsMetadata")
        public var canManageAccountSecuritySettingsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canManageAccountSettings")
        public var canManageAccountSettings: String?
        @Named("canManageAccountSettingsMetadata")
        public var canManageAccountSettingsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canManageAdmins")
        public var canManageAdmins: String?
        @Named("canManageAdminsMetadata")
        public var canManageAdminsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canManageConnect")
        public var canManageConnect: String?
        @Named("canManageConnectMetadata")
        public var canManageConnectMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canManageDocumentRetention")
        public var canManageDocumentRetention: String?
        @Named("canManageDocumentRetentionMetadata")
        public var canManageDocumentRetentionMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canManageEnvelopeTransfer")
        public var canManageEnvelopeTransfer: String?
        @Named("canManageEnvelopeTransferMetadata")
        public var canManageEnvelopeTransferMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canManageGroupsButNotUsers")
        public var canManageGroupsButNotUsers: String?
        @Named("canManageGroupsButNotUsersMetadata")
        public var canManageGroupsButNotUsersMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canManageJointAgreements")
        public var canManageJointAgreements: String?
        @Named("canManageJointAgreementsMetadata")
        public var canManageJointAgreementsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canManageReporting")
        public var canManageReporting: String?
        @Named("canManageReportingMetadata")
        public var canManageReportingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canManageSharing")
        public var canManageSharing: String?
        @Named("canManageSharingMetadata")
        public var canManageSharingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canManageSigningGroups")
        public var canManageSigningGroups: String?
        @Named("canManageSigningGroupsMetadata")
        public var canManageSigningGroupsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canManageStamps")
        public var canManageStamps: String?
        @Named("canManageStampsMetadata")
        public var canManageStampsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canManageUsers")
        public var canManageUsers: String?
        @Named("canManageUsersMetadata")
        public var canManageUsersMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("canViewUsers")
        public var canViewUsers: String?

        @inline(never)
        public init(
            canManageAccountSecuritySettings: String? = nil,
            canManageAccountSecuritySettingsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canManageAccountSettings: String? = nil,
            canManageAccountSettingsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canManageAdmins: String? = nil,
            canManageAdminsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canManageConnect: String? = nil,
            canManageConnectMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canManageDocumentRetention: String? = nil,
            canManageDocumentRetentionMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canManageEnvelopeTransfer: String? = nil,
            canManageEnvelopeTransferMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canManageGroupsButNotUsers: String? = nil,
            canManageGroupsButNotUsersMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canManageJointAgreements: String? = nil,
            canManageJointAgreementsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canManageReporting: String? = nil,
            canManageReportingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canManageSharing: String? = nil,
            canManageSharingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canManageSigningGroups: String? = nil,
            canManageSigningGroupsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canManageStamps: String? = nil,
            canManageStampsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canManageUsers: String? = nil,
            canManageUsersMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            canViewUsers: String? = nil
        ) {
            self.canManageAccountSecuritySettings = canManageAccountSecuritySettings
            self.canManageAccountSecuritySettingsMetadata = canManageAccountSecuritySettingsMetadata
            self.canManageAccountSettings = canManageAccountSettings
            self.canManageAccountSettingsMetadata = canManageAccountSettingsMetadata
            self.canManageAdmins = canManageAdmins
            self.canManageAdminsMetadata = canManageAdminsMetadata
            self.canManageConnect = canManageConnect
            self.canManageConnectMetadata = canManageConnectMetadata
            self.canManageDocumentRetention = canManageDocumentRetention
            self.canManageDocumentRetentionMetadata = canManageDocumentRetentionMetadata
            self.canManageEnvelopeTransfer = canManageEnvelopeTransfer
            self.canManageEnvelopeTransferMetadata = canManageEnvelopeTransferMetadata
            self.canManageGroupsButNotUsers = canManageGroupsButNotUsers
            self.canManageGroupsButNotUsersMetadata = canManageGroupsButNotUsersMetadata
            self.canManageJointAgreements = canManageJointAgreements
            self.canManageJointAgreementsMetadata = canManageJointAgreementsMetadata
            self.canManageReporting = canManageReporting
            self.canManageReportingMetadata = canManageReportingMetadata
            self.canManageSharing = canManageSharing
            self.canManageSharingMetadata = canManageSharingMetadata
            self.canManageSigningGroups = canManageSigningGroups
            self.canManageSigningGroupsMetadata = canManageSigningGroupsMetadata
            self.canManageStamps = canManageStamps
            self.canManageStampsMetadata = canManageStampsMetadata
            self.canManageUsers = canManageUsers
            self.canManageUsersMetadata = canManageUsersMetadata
            self.canViewUsers = canViewUsers
        }
    }
}
