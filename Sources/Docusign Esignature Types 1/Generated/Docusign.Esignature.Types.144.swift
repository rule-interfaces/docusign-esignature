import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingEntityInformationResponse: Hashable, Sendable, JSON.Coded {
        @Named("billingProfile")
        public var billingProfile: String?
        @Named("entityName")
        public var entityName: String?
        @Named("externalEntityId")
        public var externalEntityId: String?
        @Named("isExternallyBilled")
        public var isExternallyBilled: String?

        public init(billingProfile: String? = nil, entityName: String? = nil, externalEntityId: String? = nil, isExternallyBilled: String? = nil) {
            self.billingProfile = billingProfile
            self.entityName = entityName
            self.externalEntityId = externalEntityId
            self.isExternallyBilled = isExternallyBilled
        }
    }
}
