import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateUpdateSummary: Hashable, Sendable, JSON.Coded {
        @Named("bulkEnvelopeStatus")
        public var bulkEnvelopeStatus: Docusign.Esignature.BulkEnvelopeStatus?
        @Named("envelopeId")
        public var envelopeId: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("listCustomFieldUpdateResults")
        public var listCustomFieldUpdateResults: [Docusign.Esignature.ListCustomField]?
        @Named("lockInformation")
        public var lockInformation: Docusign.Esignature.EnvelopeLocks?
        @Named("purgeState")
        public var purgeState: String?
        @Named("recipientUpdateResults")
        public var recipientUpdateResults: [Docusign.Esignature.RecipientUpdateResponse]?
        @Named("tabUpdateResults")
        public var tabUpdateResults: Docusign.Esignature.EnvelopeRecipientTabs?
        @Named("textCustomFieldUpdateResults")
        public var textCustomFieldUpdateResults: [Docusign.Esignature.TextCustomField]?

        @inline(never)
        public init(
            bulkEnvelopeStatus: Docusign.Esignature.BulkEnvelopeStatus? = nil,
            envelopeId: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            listCustomFieldUpdateResults: [Docusign.Esignature.ListCustomField]? = nil,
            lockInformation: Docusign.Esignature.EnvelopeLocks? = nil,
            purgeState: String? = nil,
            recipientUpdateResults: [Docusign.Esignature.RecipientUpdateResponse]? = nil,
            tabUpdateResults: Docusign.Esignature.EnvelopeRecipientTabs? = nil,
            textCustomFieldUpdateResults: [Docusign.Esignature.TextCustomField]? = nil
        ) {
            self.bulkEnvelopeStatus = bulkEnvelopeStatus
            self.envelopeId = envelopeId
            self.errorDetails = errorDetails
            self.listCustomFieldUpdateResults = listCustomFieldUpdateResults
            self.lockInformation = lockInformation
            self.purgeState = purgeState
            self.recipientUpdateResults = recipientUpdateResults
            self.tabUpdateResults = tabUpdateResults
            self.textCustomFieldUpdateResults = textCustomFieldUpdateResults
        }
    }
}
