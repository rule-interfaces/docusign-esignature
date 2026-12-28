import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientsUpdateSummary: Hashable, Sendable, JSON.Coded {
        @Named("recipientUpdateResults")
        public var recipientUpdateResults: [Docusign.Esignature.RecipientUpdateResponse]?

        public init(recipientUpdateResults: [Docusign.Esignature.RecipientUpdateResponse]? = nil) {
            self.recipientUpdateResults = recipientUpdateResults
        }
    }
}
