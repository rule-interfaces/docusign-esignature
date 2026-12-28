import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkSendTestResponse: Hashable, Sendable, JSON.Coded {
        @Named("canBeSent")
        public var canBeSent: Bool?
        @Named("validationErrorDetails")
        public var validationErrorDetails: [String]?
        @Named("validationErrors")
        public var validationErrors: [String]?

        public init(canBeSent: Bool? = nil, validationErrorDetails: [String]? = nil, validationErrors: [String]? = nil) {
            self.canBeSent = canBeSent
            self.validationErrorDetails = validationErrorDetails
            self.validationErrors = validationErrors
        }
    }
}
