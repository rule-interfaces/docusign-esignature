import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentGatewayAccount: Hashable, Sendable, JSON.Coded {
        @Named("allowCustomMetadata")
        public var allowCustomMetadata: Bool?
        public var config: Docusign.Esignature.PaymentGatewayAccountSetting?
        @Named("displayName")
        public var displayName: String?
        @Named("isEnabled")
        public var isEnabled: String?
        @Named("isLegacy")
        public var isLegacy: String?
        @Named("lastModified")
        public var lastModified: String?
        @Named("paymentGateway")
        public var paymentGateway: String?
        @Named("paymentGatewayAccountId")
        public var paymentGatewayAccountId: String?
        @Named("paymentGatewayDisplayName")
        public var paymentGatewayDisplayName: String?
        @Named("payPalLegacySettings")
        public var payPalLegacySettings: Docusign.Esignature.PayPalLegacySettings?
        @Named("supportedCurrencies")
        public var supportedCurrencies: [String]?
        @Named("supportedPaymentMethods")
        public var supportedPaymentMethods: [String]?
        @Named("supportedPaymentMethodsWithOptions")
        public var supportedPaymentMethodsWithOptions: [Docusign.Esignature.PaymentMethodWithOptions]?
        @Named("zeroDecimalCurrencies")
        public var zeroDecimalCurrencies: [String]?

        public init(
            allowCustomMetadata: Bool? = nil,
            config: Docusign.Esignature.PaymentGatewayAccountSetting? = nil,
            displayName: String? = nil,
            isEnabled: String? = nil,
            isLegacy: String? = nil,
            lastModified: String? = nil,
            paymentGateway: String? = nil,
            paymentGatewayAccountId: String? = nil,
            paymentGatewayDisplayName: String? = nil,
            payPalLegacySettings: Docusign.Esignature.PayPalLegacySettings? = nil,
            supportedCurrencies: [String]? = nil,
            supportedPaymentMethods: [String]? = nil,
            supportedPaymentMethodsWithOptions: [Docusign.Esignature.PaymentMethodWithOptions]? = nil,
            zeroDecimalCurrencies: [String]? = nil
        ) {
            self.allowCustomMetadata = allowCustomMetadata
            self.config = config
            self.displayName = displayName
            self.isEnabled = isEnabled
            self.isLegacy = isLegacy
            self.lastModified = lastModified
            self.paymentGateway = paymentGateway
            self.paymentGatewayAccountId = paymentGatewayAccountId
            self.paymentGatewayDisplayName = paymentGatewayDisplayName
            self.payPalLegacySettings = payPalLegacySettings
            self.supportedCurrencies = supportedCurrencies
            self.supportedPaymentMethods = supportedPaymentMethods
            self.supportedPaymentMethodsWithOptions = supportedPaymentMethodsWithOptions
            self.zeroDecimalCurrencies = zeroDecimalCurrencies
        }
    }
}
