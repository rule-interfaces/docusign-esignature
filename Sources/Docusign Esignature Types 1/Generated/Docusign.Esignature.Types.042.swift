import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attachment: Hashable, Sendable, JSON.Coded {
        @Named("accessControl")
        public var accessControl: String?
        @Named("attachmentId")
        public var attachmentId: String?
        @Named("attachmentType")
        public var attachmentType: String?
        public var data: String?
        public var label: String?
        public var name: String?
        @Named("remoteUrl")
        public var remoteUrl: String?

        public init(
            accessControl: String? = nil,
            attachmentId: String? = nil,
            attachmentType: String? = nil,
            data: String? = nil,
            label: String? = nil,
            name: String? = nil,
            remoteUrl: String? = nil
        ) {
            self.accessControl = accessControl
            self.attachmentId = attachmentId
            self.attachmentType = attachmentType
            self.data = data
            self.label = label
            self.name = name
            self.remoteUrl = remoteUrl
        }
    }
}
