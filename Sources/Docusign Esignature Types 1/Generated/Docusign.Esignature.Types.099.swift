import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountSignature: Hashable, Sendable, JSON.Coded {
        @Named("adoptedDateTime")
        public var adoptedDateTime: String?
        @Named("createdDateTime")
        public var createdDateTime: String?
        @Named("customField")
        public var customField: String?
        @Named("dateStampProperties")
        public var dateStampProperties: Docusign.Esignature.DateStampProperties?
        @Named("disallowUserResizeStamp")
        public var disallowUserResizeStamp: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("externalID")
        public var externalId: String?
        @Named("imageBase64")
        public var imageBase64: String?
        @Named("imageType")
        public var imageType: String?
        @Named("initials150ImageId")
        public var initials150ImageId: String?
        @Named("initialsImageUri")
        public var initialsImageUri: String?
        @Named("isDefault")
        public var isDefault: String?
        @Named("lastModifiedDateTime")
        public var lastModifiedDateTime: String?
        @Named("nrdsId")
        public var nrdsId: String?
        @Named("nrdsLastName")
        public var nrdsLastName: String?
        @Named("nrdsStatus")
        public var nrdsStatus: String?
        @Named("phoneticName")
        public var phoneticName: String?
        @Named("signature150ImageId")
        public var signature150ImageId: String?
        @Named("signatureFont")
        public var signatureFont: String?
        @Named("signatureGroups")
        public var signatureGroups: [Docusign.Esignature.SignatureGroup]?
        @Named("signatureId")
        public var signatureId: String?
        @Named("signatureImageUri")
        public var signatureImageUri: String?
        @Named("signatureInitials")
        public var signatureInitials: String?
        @Named("signatureName")
        public var signatureName: String?
        @Named("signatureRights")
        public var signatureRights: String?
        @Named("signatureType")
        public var signatureType: String?
        @Named("signatureUsers")
        public var signatureUsers: [Docusign.Esignature.SignatureUser]?
        @Named("stampFormat")
        public var stampFormat: String?
        @Named("stampImageUri")
        public var stampImageUri: String?
        @Named("stampSizeMM")
        public var stampSizeMm: String?
        @Named("stampType")
        public var stampType: String?
        public var status: String?

        @inline(never)
        public init(
            adoptedDateTime: String? = nil,
            createdDateTime: String? = nil,
            customField: String? = nil,
            dateStampProperties: Docusign.Esignature.DateStampProperties? = nil,
            disallowUserResizeStamp: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            externalId: String? = nil,
            imageBase64: String? = nil,
            imageType: String? = nil,
            initials150ImageId: String? = nil,
            initialsImageUri: String? = nil,
            isDefault: String? = nil,
            lastModifiedDateTime: String? = nil,
            nrdsId: String? = nil,
            nrdsLastName: String? = nil,
            nrdsStatus: String? = nil,
            phoneticName: String? = nil,
            signature150ImageId: String? = nil,
            signatureFont: String? = nil,
            signatureGroups: [Docusign.Esignature.SignatureGroup]? = nil,
            signatureId: String? = nil,
            signatureImageUri: String? = nil,
            signatureInitials: String? = nil,
            signatureName: String? = nil,
            signatureRights: String? = nil,
            signatureType: String? = nil,
            signatureUsers: [Docusign.Esignature.SignatureUser]? = nil,
            stampFormat: String? = nil,
            stampImageUri: String? = nil,
            stampSizeMm: String? = nil,
            stampType: String? = nil,
            status: String? = nil
        ) {
            self.adoptedDateTime = adoptedDateTime
            self.createdDateTime = createdDateTime
            self.customField = customField
            self.dateStampProperties = dateStampProperties
            self.disallowUserResizeStamp = disallowUserResizeStamp
            self.errorDetails = errorDetails
            self.externalId = externalId
            self.imageBase64 = imageBase64
            self.imageType = imageType
            self.initials150ImageId = initials150ImageId
            self.initialsImageUri = initialsImageUri
            self.isDefault = isDefault
            self.lastModifiedDateTime = lastModifiedDateTime
            self.nrdsId = nrdsId
            self.nrdsLastName = nrdsLastName
            self.nrdsStatus = nrdsStatus
            self.phoneticName = phoneticName
            self.signature150ImageId = signature150ImageId
            self.signatureFont = signatureFont
            self.signatureGroups = signatureGroups
            self.signatureId = signatureId
            self.signatureImageUri = signatureImageUri
            self.signatureInitials = signatureInitials
            self.signatureName = signatureName
            self.signatureRights = signatureRights
            self.signatureType = signatureType
            self.signatureUsers = signatureUsers
            self.stampFormat = stampFormat
            self.stampImageUri = stampImageUri
            self.stampSizeMm = stampSizeMm
            self.stampType = stampType
            self.status = status
        }
    }
}
