import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedExternalPrimaryAccount: Hashable, Sendable, JSON.Coded {
        @Named("accountName")
        public var accountName: String?
        @Named("configurationId")
        public var configurationId: String?
        public var email: String?
        @Named("exemptMembersOfSameAccountFromAuth")
        public var exemptMembersOfSameAccountFromAuth: String?
        @Named("linkId")
        public var linkId: String?
        @Named("pdfFieldHandlingOption")
        public var pdfFieldHandlingOption: String?
        @Named("pdfFieldHandlingPrefillTabPermission")
        public var pdfFieldHandlingPrefillTabPermission: String?
        @Named("pdfFieldHandlingStandardInputTabPermission")
        public var pdfFieldHandlingStandardInputTabPermission: String?
        @Named("pdfFieldHandlingStandardTabPermission")
        public var pdfFieldHandlingStandardTabPermission: String?
        @Named("recipientAuthRequirements")
        public var recipientAuthRequirements: Docusign.Esignature.ExternalPrimaryAccountRecipientAuthRequirements?
        public var status: String?
        @Named("userId")
        public var userId: String?

        public init(
            accountName: String? = nil,
            configurationId: String? = nil,
            email: String? = nil,
            exemptMembersOfSameAccountFromAuth: String? = nil,
            linkId: String? = nil,
            pdfFieldHandlingOption: String? = nil,
            pdfFieldHandlingPrefillTabPermission: String? = nil,
            pdfFieldHandlingStandardInputTabPermission: String? = nil,
            pdfFieldHandlingStandardTabPermission: String? = nil,
            recipientAuthRequirements: Docusign.Esignature.ExternalPrimaryAccountRecipientAuthRequirements? = nil,
            status: String? = nil,
            userId: String? = nil
        ) {
            self.accountName = accountName
            self.configurationId = configurationId
            self.email = email
            self.exemptMembersOfSameAccountFromAuth = exemptMembersOfSameAccountFromAuth
            self.linkId = linkId
            self.pdfFieldHandlingOption = pdfFieldHandlingOption
            self.pdfFieldHandlingPrefillTabPermission = pdfFieldHandlingPrefillTabPermission
            self.pdfFieldHandlingStandardInputTabPermission = pdfFieldHandlingStandardInputTabPermission
            self.pdfFieldHandlingStandardTabPermission = pdfFieldHandlingStandardTabPermission
            self.recipientAuthRequirements = recipientAuthRequirements
            self.status = status
            self.userId = userId
        }
    }
}
