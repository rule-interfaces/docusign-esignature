import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientSMSAuthentication: Hashable, Sendable, JSON.Coded {
        @Named("senderProvidedNumbers")
        public var senderProvidedNumbers: [String]?
        @Named("senderProvidedNumbersMetadata")
        public var senderProvidedNumbersMetadata: Docusign.Esignature.PropertyMetadata?

        public init(senderProvidedNumbers: [String]? = nil, senderProvidedNumbersMetadata: Docusign.Esignature.PropertyMetadata? = nil) {
            self.senderProvidedNumbers = senderProvidedNumbers
            self.senderProvidedNumbersMetadata = senderProvidedNumbersMetadata
        }
    }
}
