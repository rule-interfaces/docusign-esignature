import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientPhoneAuthentication: Hashable, Sendable, JSON.Coded {
        @Named("recipMayProvideNumber")
        public var recipMayProvideNumber: String?
        @Named("recipMayProvideNumberMetadata")
        public var recipMayProvideNumberMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("recordVoicePrint")
        public var recordVoicePrint: String?
        @Named("recordVoicePrintMetadata")
        public var recordVoicePrintMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("senderProvidedNumbers")
        public var senderProvidedNumbers: [String]?
        @Named("senderProvidedNumbersMetadata")
        public var senderProvidedNumbersMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("validateRecipProvidedNumber")
        public var validateRecipProvidedNumber: String?
        @Named("validateRecipProvidedNumberMetadata")
        public var validateRecipProvidedNumberMetadata: Docusign.Esignature.PropertyMetadata?

        public init(
            recipMayProvideNumber: String? = nil,
            recipMayProvideNumberMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            recordVoicePrint: String? = nil,
            recordVoicePrintMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            senderProvidedNumbers: [String]? = nil,
            senderProvidedNumbersMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            validateRecipProvidedNumber: String? = nil,
            validateRecipProvidedNumberMetadata: Docusign.Esignature.PropertyMetadata? = nil
        ) {
            self.recipMayProvideNumber = recipMayProvideNumber
            self.recipMayProvideNumberMetadata = recipMayProvideNumberMetadata
            self.recordVoicePrint = recordVoicePrint
            self.recordVoicePrintMetadata = recordVoicePrintMetadata
            self.senderProvidedNumbers = senderProvidedNumbers
            self.senderProvidedNumbersMetadata = senderProvidedNumbersMetadata
            self.validateRecipProvidedNumber = validateRecipProvidedNumber
            self.validateRecipProvidedNumberMetadata = validateRecipProvidedNumberMetadata
        }
    }
}
