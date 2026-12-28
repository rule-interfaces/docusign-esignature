import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stamp: Hashable, Sendable, JSON.Coded {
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
        @Named("lastModifiedDateTime")
        public var lastModifiedDateTime: String?
        @Named("phoneticName")
        public var phoneticName: String?
        @Named("signatureName")
        public var signatureName: String?
        @Named("stampFormat")
        public var stampFormat: String?
        @Named("stampImageUri")
        public var stampImageUri: String?
        @Named("stampSizeMM")
        public var stampSizeMm: String?
        public var status: String?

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
            lastModifiedDateTime: String? = nil,
            phoneticName: String? = nil,
            signatureName: String? = nil,
            stampFormat: String? = nil,
            stampImageUri: String? = nil,
            stampSizeMm: String? = nil,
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
            self.lastModifiedDateTime = lastModifiedDateTime
            self.phoneticName = phoneticName
            self.signatureName = signatureName
            self.stampFormat = stampFormat
            self.stampImageUri = stampImageUri
            self.stampSizeMm = stampSizeMm
            self.status = status
        }
    }
}
