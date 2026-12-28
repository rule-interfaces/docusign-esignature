import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConsentDetails: Hashable, Sendable, JSON.Coded {
        @Named("consentKey")
        public var consentKey: String?
        @Named("deliveryMethod")
        public var deliveryMethod: String?
        @Named("signerConsentStatus")
        public var signerConsentStatus: String?

        public init(consentKey: String? = nil, deliveryMethod: String? = nil, signerConsentStatus: String? = nil) {
            self.consentKey = consentKey
            self.deliveryMethod = deliveryMethod
            self.signerConsentStatus = signerConsentStatus
        }
    }
}
