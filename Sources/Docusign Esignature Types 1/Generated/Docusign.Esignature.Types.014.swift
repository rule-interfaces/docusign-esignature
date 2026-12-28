import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentProcessorInformation: Hashable, Sendable, JSON.Coded {
        public var address: Docusign.Esignature.AddressInformation?
        @Named("billingAgreementId")
        public var billingAgreementId: String?
        public var email: String?

        public init(address: Docusign.Esignature.AddressInformation? = nil, billingAgreementId: String? = nil, email: String? = nil) {
            self.address = address
            self.billingAgreementId = billingAgreementId
            self.email = email
        }
    }
}
