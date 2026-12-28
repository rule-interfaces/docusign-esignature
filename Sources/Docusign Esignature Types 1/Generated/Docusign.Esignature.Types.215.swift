import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalPrimaryAccountRecipientAuthRequirements: Hashable, Sendable, JSON.Coded {
        @Named("accessCode")
        public var accessCode: String?
        @Named("idVerification")
        public var idVerification: String?
        public var kba: String?
        public var phone: String?

        public init(accessCode: String? = nil, idVerification: String? = nil, kba: String? = nil, phone: String? = nil) {
            self.accessCode = accessCode
            self.idVerification = idVerification
            self.kba = kba
            self.phone = phone
        }
    }
}
