import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptiveRecipientInformation: Hashable, Sendable, JSON.Coded {
        @Named("captiveRecipients")
        public var captiveRecipients: [Docusign.Esignature.CaptiveRecipient]?

        public init(captiveRecipients: [Docusign.Esignature.CaptiveRecipient]? = nil) {
            self.captiveRecipients = captiveRecipients
        }
    }
}
