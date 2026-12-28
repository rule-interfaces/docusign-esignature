import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountAddress: Hashable, Sendable, JSON.Coded {
        public var address1: String?
        public var address2: String?
        public var city: String?
        public var country: String?
        public var email: String?
        public var fax: String?
        @Named("firstName")
        public var firstName: String?
        @Named("lastName")
        public var lastName: String?
        public var phone: String?
        @Named("postalCode")
        public var postalCode: String?
        public var state: String?
        @Named("supportedCountries")
        public var supportedCountries: [Docusign.Esignature.Country]?

        public init(
            address1: String? = nil,
            address2: String? = nil,
            city: String? = nil,
            country: String? = nil,
            email: String? = nil,
            fax: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            phone: String? = nil,
            postalCode: String? = nil,
            state: String? = nil,
            supportedCountries: [Docusign.Esignature.Country]? = nil
        ) {
            self.address1 = address1
            self.address2 = address2
            self.city = city
            self.country = country
            self.email = email
            self.fax = fax
            self.firstName = firstName
            self.lastName = lastName
            self.phone = phone
            self.postalCode = postalCode
            self.state = state
            self.supportedCountries = supportedCountries
        }
    }
}
