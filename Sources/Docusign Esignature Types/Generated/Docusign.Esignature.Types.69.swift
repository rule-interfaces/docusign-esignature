import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopeTemplateResults: Hashable, Sendable, JSON.Coded {
        @Named("endPosition")
        public var endPosition: String?
        @Named("envelopeTemplates")
        public var envelopeTemplates: [Docusign.Esignature.EnvelopeTemplate]?
        public var folders: [Docusign.Esignature.Folder]?
        @Named("nextUri")
        public var nextUri: String?
        @Named("previousUri")
        public var previousUri: String?
        @Named("resultSetSize")
        public var resultSetSize: String?
        @Named("startPosition")
        public var startPosition: String?
        @Named("totalSetSize")
        public var totalSetSize: String?

        public init(
            endPosition: String? = nil,
            envelopeTemplates: [Docusign.Esignature.EnvelopeTemplate]? = nil,
            folders: [Docusign.Esignature.Folder]? = nil,
            nextUri: String? = nil,
            previousUri: String? = nil,
            resultSetSize: String? = nil,
            startPosition: String? = nil,
            totalSetSize: String? = nil
        ) {
            self.endPosition = endPosition
            self.envelopeTemplates = envelopeTemplates
            self.folders = folders
            self.nextUri = nextUri
            self.previousUri = previousUri
            self.resultSetSize = resultSetSize
            self.startPosition = startPosition
            self.totalSetSize = totalSetSize
        }
    }
}
