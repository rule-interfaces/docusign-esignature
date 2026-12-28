import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressInformation: Hashable, Sendable, JSON.Coded {
        public var address1: String?
        public var address2: String?
        public var city: String?
        public var country: String?
        public var fax: String?
        public var phone: String?
        @Named("postalCode")
        public var postalCode: String?
        @Named("stateOrProvince")
        public var stateOrProvince: String?
        @Named("zipPlus4")
        public var zipPlus4: String?

        public init(
            address1: String? = nil,
            address2: String? = nil,
            city: String? = nil,
            country: String? = nil,
            fax: String? = nil,
            phone: String? = nil,
            postalCode: String? = nil,
            stateOrProvince: String? = nil,
            zipPlus4: String? = nil
        ) {
            self.address1 = address1
            self.address2 = address2
            self.city = city
            self.country = country
            self.fax = fax
            self.phone = phone
            self.postalCode = postalCode
            self.stateOrProvince = stateOrProvince
            self.zipPlus4 = zipPlus4
        }
    }
}
