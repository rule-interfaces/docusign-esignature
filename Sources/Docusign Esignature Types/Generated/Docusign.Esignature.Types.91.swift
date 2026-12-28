import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientIdentityVerification: Hashable, Sendable, JSON.Coded {
        @Named("inputOptions")
        public var inputOptions: [Docusign.Esignature.RecipientIdentityInputOption]?
        @Named("workflowId")
        public var workflowId: String?
        @Named("workflowIdMetadata")
        public var workflowIdMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("workflowLabel")
        public var workflowLabel: String?

        public init(
            inputOptions: [Docusign.Esignature.RecipientIdentityInputOption]? = nil,
            workflowId: String? = nil,
            workflowIdMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            workflowLabel: String? = nil
        ) {
            self.inputOptions = inputOptions
            self.workflowId = workflowId
            self.workflowIdMetadata = workflowIdMetadata
            self.workflowLabel = workflowLabel
        }
    }
}
