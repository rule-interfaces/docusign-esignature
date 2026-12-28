import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientEmailNotification: Hashable, Sendable, JSON.Coded {
        @Named("emailBody")
        public var emailBody: String?
        @Named("emailBodyMetadata")
        public var emailBodyMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("emailSubject")
        public var emailSubject: String?
        @Named("emailSubjectMetadata")
        public var emailSubjectMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("supportedLanguage")
        public var supportedLanguage: String?
        @Named("supportedLanguageMetadata")
        public var supportedLanguageMetadata: Docusign.Esignature.PropertyMetadata?

        public init(
            emailBody: String? = nil,
            emailBodyMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            emailSubject: String? = nil,
            emailSubjectMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            supportedLanguage: String? = nil,
            supportedLanguageMetadata: Docusign.Esignature.PropertyMetadata? = nil
        ) {
            self.emailBody = emailBody
            self.emailBodyMetadata = emailBodyMetadata
            self.emailSubject = emailSubject
            self.emailSubjectMetadata = emailSubjectMetadata
            self.supportedLanguage = supportedLanguage
            self.supportedLanguageMetadata = supportedLanguageMetadata
        }
    }
}
