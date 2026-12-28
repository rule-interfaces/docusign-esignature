import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountIdentityVerificationWorkflow: Hashable, Sendable, JSON.Coded {
        @Named("defaultDescription")
        public var defaultDescription: String?
        @Named("defaultName")
        public var defaultName: String?
        @Named("displayOrder")
        public var displayOrder: String?
        @Named("inputOptions")
        public var inputOptions: [Docusign.Esignature.AccountIdentityInputOption]?
        @Named("isDisabled")
        public var isDisabled: String?
        @Named("ownerType")
        public var ownerType: String?
        @Named("signatureProvider")
        public var signatureProvider: Docusign.Esignature.AccountSignatureProvider?
        @Named("workflowId")
        public var workflowId: String?
        @Named("workflowLabel")
        public var workflowLabel: String?
        @Named("workflowResourceKey")
        public var workflowResourceKey: String?

        public init(
            defaultDescription: String? = nil,
            defaultName: String? = nil,
            displayOrder: String? = nil,
            inputOptions: [Docusign.Esignature.AccountIdentityInputOption]? = nil,
            isDisabled: String? = nil,
            ownerType: String? = nil,
            signatureProvider: Docusign.Esignature.AccountSignatureProvider? = nil,
            workflowId: String? = nil,
            workflowLabel: String? = nil,
            workflowResourceKey: String? = nil
        ) {
            self.defaultDescription = defaultDescription
            self.defaultName = defaultName
            self.displayOrder = displayOrder
            self.inputOptions = inputOptions
            self.isDisabled = isDisabled
            self.ownerType = ownerType
            self.signatureProvider = signatureProvider
            self.workflowId = workflowId
            self.workflowLabel = workflowLabel
            self.workflowResourceKey = workflowResourceKey
        }
    }
}
