import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var combined: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("recipientId")
        public var recipientId: String?
        @Named("recipientIdGuid")
        public var recipientIdGuid: String?
        public var tabs: Docusign.Esignature.EnvelopeRecipientTabs?

        public init(
            combined: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            recipientId: String? = nil,
            recipientIdGuid: String? = nil,
            tabs: Docusign.Esignature.EnvelopeRecipientTabs? = nil
        ) {
            self.combined = combined
            self.errorDetails = errorDetails
            self.recipientId = recipientId
            self.recipientIdGuid = recipientIdGuid
            self.tabs = tabs
        }
    }
}
