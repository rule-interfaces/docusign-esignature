import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditCardInformation: Hashable, Sendable, JSON.Coded {
        public var address: Docusign.Esignature.AddressInformation?
        @Named("cardLastDigits")
        public var cardLastDigits: String?
        @Named("cardNumber")
        public var cardNumber: String?
        @Named("cardType")
        public var cardType: String?
        @Named("cvNumber")
        public var cvNumber: String?
        @Named("expirationMonth")
        public var expirationMonth: String?
        @Named("expirationYear")
        public var expirationYear: String?
        @Named("nameOnCard")
        public var nameOnCard: String?
        @Named("tokenizedCard")
        public var tokenizedCard: String?

        public init(
            address: Docusign.Esignature.AddressInformation? = nil,
            cardLastDigits: String? = nil,
            cardNumber: String? = nil,
            cardType: String? = nil,
            cvNumber: String? = nil,
            expirationMonth: String? = nil,
            expirationYear: String? = nil,
            nameOnCard: String? = nil,
            tokenizedCard: String? = nil
        ) {
            self.address = address
            self.cardLastDigits = cardLastDigits
            self.cardNumber = cardNumber
            self.cardType = cardType
            self.cvNumber = cvNumber
            self.expirationMonth = expirationMonth
            self.expirationYear = expirationYear
            self.nameOnCard = nameOnCard
            self.tokenizedCard = tokenizedCard
        }
    }
}
