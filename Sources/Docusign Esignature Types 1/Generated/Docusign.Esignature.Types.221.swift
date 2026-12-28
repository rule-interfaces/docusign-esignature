import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileType: Hashable, Sendable, JSON.Coded {
        @Named("fileExtension")
        public var fileExtension: String?
        @Named("mimeType")
        public var mimeType: String?

        public init(fileExtension: String? = nil, mimeType: String? = nil) {
            self.fileExtension = fileExtension
            self.mimeType = mimeType
        }
    }
}
