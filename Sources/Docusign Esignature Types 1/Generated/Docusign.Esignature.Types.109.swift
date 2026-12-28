import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileTypeList: Hashable, Sendable, JSON.Coded {
        @Named("fileTypes")
        public var fileTypes: [Docusign.Esignature.FileType]?

        public init(fileTypes: [Docusign.Esignature.FileType]? = nil) {
            self.fileTypes = fileTypes
        }
    }
}
