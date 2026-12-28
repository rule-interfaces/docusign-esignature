import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethodWithOptions: Hashable, Sendable, JSON.Coded {
        @Named("supportedCurrencies")
        public var supportedCurrencies: [String]?
        @Named("supportedOptions")
        public var supportedOptions: [String]?
        public var type: String?

        public init(supportedCurrencies: [String]? = nil, supportedOptions: [String]? = nil, type: String? = nil) {
            self.supportedCurrencies = supportedCurrencies
            self.supportedOptions = supportedOptions
            self.type = type
        }
    }
}
