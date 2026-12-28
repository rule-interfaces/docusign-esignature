import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopeAttachment: Hashable, Sendable, JSON.Coded {
        @Named("accessControl")
        public var accessControl: String?
        @Named("attachmentId")
        public var attachmentId: String?
        @Named("attachmentType")
        public var attachmentType: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        public var label: String?
        public var name: String?

        public init(
            accessControl: String? = nil,
            attachmentId: String? = nil,
            attachmentType: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            label: String? = nil,
            name: String? = nil
        ) {
            self.accessControl = accessControl
            self.attachmentId = attachmentId
            self.attachmentType = attachmentType
            self.errorDetails = errorDetails
            self.label = label
            self.name = name
        }
    }
}
