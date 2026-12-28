import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalFolder: Hashable, Sendable, JSON.Coded {
        @Named("endPosition")
        public var endPosition: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ExternalDocServiceErrorDetails?
        public var id: String?
        public var items: [Docusign.Esignature.ExternalFile]?
        public var name: String?
        @Named("nextUri")
        public var nextUri: String?
        @Named("previousUri")
        public var previousUri: String?
        @Named("resultSetSize")
        public var resultSetSize: String?
        @Named("skyDriveSkipToken")
        public var skyDriveSkipToken: String?
        @Named("startPosition")
        public var startPosition: String?
        @Named("totalSetSize")
        public var totalSetSize: String?

        public init(
            endPosition: String? = nil,
            errorDetails: Docusign.Esignature.ExternalDocServiceErrorDetails? = nil,
            id: String? = nil,
            items: [Docusign.Esignature.ExternalFile]? = nil,
            name: String? = nil,
            nextUri: String? = nil,
            previousUri: String? = nil,
            resultSetSize: String? = nil,
            skyDriveSkipToken: String? = nil,
            startPosition: String? = nil,
            totalSetSize: String? = nil
        ) {
            self.endPosition = endPosition
            self.errorDetails = errorDetails
            self.id = id
            self.items = items
            self.name = name
            self.nextUri = nextUri
            self.previousUri = previousUri
            self.resultSetSize = resultSetSize
            self.skyDriveSkipToken = skyDriveSkipToken
            self.startPosition = startPosition
            self.totalSetSize = totalSetSize
        }
    }
}
