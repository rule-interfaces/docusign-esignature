import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CurrencyPlanPrice: Hashable, Sendable, JSON.Coded {
        @Named("currencyCode")
        public var currencyCode: String?
        @Named("currencySymbol")
        public var currencySymbol: String?
        @Named("perSeatPrice")
        public var perSeatPrice: String?
        @Named("supportedCardTypes")
        public var supportedCardTypes: Docusign.Esignature.CreditCardTypes?
        @Named("supportIncidentFee")
        public var supportIncidentFee: String?
        @Named("supportPlanFee")
        public var supportPlanFee: String?

        public init(
            currencyCode: String? = nil,
            currencySymbol: String? = nil,
            perSeatPrice: String? = nil,
            supportedCardTypes: Docusign.Esignature.CreditCardTypes? = nil,
            supportIncidentFee: String? = nil,
            supportPlanFee: String? = nil
        ) {
            self.currencyCode = currencyCode
            self.currencySymbol = currencySymbol
            self.perSeatPrice = perSeatPrice
            self.supportedCardTypes = supportedCardTypes
            self.supportIncidentFee = supportIncidentFee
            self.supportPlanFee = supportPlanFee
        }
    }
}
