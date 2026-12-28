import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocGenSyntaxError: Hashable, Sendable, JSON.Coded {
        @Named("errorCode")
        public var errorCode: String?
        public var message: String?
        @Named("tagIdentifier")
        public var tagIdentifier: String?

        public init(errorCode: String? = nil, message: String? = nil, tagIdentifier: String? = nil) {
            self.errorCode = errorCode
            self.message = message
            self.tagIdentifier = tagIdentifier
        }
    }
}
