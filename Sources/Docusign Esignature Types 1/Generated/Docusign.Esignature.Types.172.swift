import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentDetails: Hashable, Sendable, JSON.Coded {
        @Named("allowedPaymentMethods")
        public var allowedPaymentMethods: [String]?
        @Named("chargeId")
        public var chargeId: String?
        @Named("currencyCode")
        public var currencyCode: String?
        @Named("currencyCodeMetadata")
        public var currencyCodeMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("customerId")
        public var customerId: String?
        @Named("customMetadata")
        public var customMetadata: String?
        @Named("customMetadataRequired")
        public var customMetadataRequired: Bool?
        @Named("gatewayAccountId")
        public var gatewayAccountId: String?
        @Named("gatewayAccountIdMetadata")
        public var gatewayAccountIdMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("gatewayDisplayName")
        public var gatewayDisplayName: String?
        @Named("gatewayName")
        public var gatewayName: String?
        @Named("lineItems")
        public var lineItems: [Docusign.Esignature.PaymentLineItem]?
        @Named("paymentOption")
        public var paymentOption: String?
        @Named("paymentSourceId")
        public var paymentSourceId: String?
        @Named("signerValues")
        public var signerValues: Docusign.Esignature.PaymentSignerValues?
        public var status: String?
        @Named("subGatewayName")
        public var subGatewayName: String?
        public var total: Docusign.Esignature.Money?

        public init(
            allowedPaymentMethods: [String]? = nil,
            chargeId: String? = nil,
            currencyCode: String? = nil,
            currencyCodeMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            customerId: String? = nil,
            customMetadata: String? = nil,
            customMetadataRequired: Bool? = nil,
            gatewayAccountId: String? = nil,
            gatewayAccountIdMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            gatewayDisplayName: String? = nil,
            gatewayName: String? = nil,
            lineItems: [Docusign.Esignature.PaymentLineItem]? = nil,
            paymentOption: String? = nil,
            paymentSourceId: String? = nil,
            signerValues: Docusign.Esignature.PaymentSignerValues? = nil,
            status: String? = nil,
            subGatewayName: String? = nil,
            total: Docusign.Esignature.Money? = nil
        ) {
            self.allowedPaymentMethods = allowedPaymentMethods
            self.chargeId = chargeId
            self.currencyCode = currencyCode
            self.currencyCodeMetadata = currencyCodeMetadata
            self.customerId = customerId
            self.customMetadata = customMetadata
            self.customMetadataRequired = customMetadataRequired
            self.gatewayAccountId = gatewayAccountId
            self.gatewayAccountIdMetadata = gatewayAccountIdMetadata
            self.gatewayDisplayName = gatewayDisplayName
            self.gatewayName = gatewayName
            self.lineItems = lineItems
            self.paymentOption = paymentOption
            self.paymentSourceId = paymentSourceId
            self.signerValues = signerValues
            self.status = status
            self.subGatewayName = subGatewayName
            self.total = total
        }
    }
}
