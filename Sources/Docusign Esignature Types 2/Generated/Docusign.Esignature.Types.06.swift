import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contact: Hashable, Sendable, JSON.Coded {
        @Named("canManage")
        public var canManage: String?
        @Named("cloudProvider")
        public var cloudProvider: String?
        @Named("cloudProviderContainerId")
        public var cloudProviderContainerId: String?
        @Named("contactId")
        public var contactId: String?
        @Named("contactPhoneNumbers")
        public var contactPhoneNumbers: [Docusign.Esignature.ContactPhoneNumber]?
        @Named("contactUri")
        public var contactUri: String?
        public var emails: [String]?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("isOwner")
        public var isOwner: Bool?
        public var name: String?
        @Named("notaryContactDetails")
        public var notaryContactDetails: Docusign.Esignature.NotaryContactDetails?
        public var organization: String?
        @Named("roomContactType")
        public var roomContactType: String?
        public var shared: String?
        @Named("signingGroup")
        public var signingGroup: String?
        @Named("signingGroupName")
        public var signingGroupName: String?

        public init(
            canManage: String? = nil,
            cloudProvider: String? = nil,
            cloudProviderContainerId: String? = nil,
            contactId: String? = nil,
            contactPhoneNumbers: [Docusign.Esignature.ContactPhoneNumber]? = nil,
            contactUri: String? = nil,
            emails: [String]? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            isOwner: Bool? = nil,
            name: String? = nil,
            notaryContactDetails: Docusign.Esignature.NotaryContactDetails? = nil,
            organization: String? = nil,
            roomContactType: String? = nil,
            shared: String? = nil,
            signingGroup: String? = nil,
            signingGroupName: String? = nil
        ) {
            self.canManage = canManage
            self.cloudProvider = cloudProvider
            self.cloudProviderContainerId = cloudProviderContainerId
            self.contactId = contactId
            self.contactPhoneNumbers = contactPhoneNumbers
            self.contactUri = contactUri
            self.emails = emails
            self.errorDetails = errorDetails
            self.isOwner = isOwner
            self.name = name
            self.notaryContactDetails = notaryContactDetails
            self.organization = organization
            self.roomContactType = roomContactType
            self.shared = shared
            self.signingGroup = signingGroup
            self.signingGroupName = signingGroupName
        }
    }
}
