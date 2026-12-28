import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactPhoneNumber: Hashable, Sendable, JSON.Coded {
        @Named("phoneNumber")
        public var phoneNumber: String?
        @Named("phoneType")
        public var phoneType: String?

        public init(phoneNumber: String? = nil, phoneType: String? = nil) {
            self.phoneNumber = phoneNumber
            self.phoneType = phoneType
        }
    }
}
