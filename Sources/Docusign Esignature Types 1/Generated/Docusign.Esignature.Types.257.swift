import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayPalLegacySettings: Hashable, Sendable, JSON.Coded {
        public var currency: String?
        public var partner: String?
        public var password: String?
        @Named("userName")
        public var userName: String?
        public var vendor: String?

        public init(currency: String? = nil, partner: String? = nil, password: String? = nil, userName: String? = nil, vendor: String? = nil) {
            self.currency = currency
            self.partner = partner
            self.password = password
            self.userName = userName
            self.vendor = vendor
        }
    }
}
