import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateViewSettings: Hashable, Sendable, JSON.Coded {
        @Named("backButtonAction")
        public var backButtonAction: String?
        @Named("documentSettings")
        public var documentSettings: Docusign.Esignature.EnvelopeViewDocumentSettings?
        @Named("envelopeCustomFieldSettings")
        public var envelopeCustomFieldSettings: Docusign.Esignature.EnvelopeViewEnvelopeCustomFieldSettings?
        @Named("lockToken")
        public var lockToken: String?
        @Named("recipientSettings")
        public var recipientSettings: Docusign.Esignature.TemplateViewRecipientSettings?
        @Named("showAdvancedOptions")
        public var showAdvancedOptions: String?
        @Named("showBackButton")
        public var showBackButton: String?
        @Named("showDiscardAction")
        public var showDiscardAction: String?
        @Named("showHeaderActions")
        public var showHeaderActions: String?
        @Named("startingScreen")
        public var startingScreen: String?
        @Named("taggerSettings")
        public var taggerSettings: Docusign.Esignature.EnvelopeViewTaggerSettings?

        public init(
            backButtonAction: String? = nil,
            documentSettings: Docusign.Esignature.EnvelopeViewDocumentSettings? = nil,
            envelopeCustomFieldSettings: Docusign.Esignature.EnvelopeViewEnvelopeCustomFieldSettings? = nil,
            lockToken: String? = nil,
            recipientSettings: Docusign.Esignature.TemplateViewRecipientSettings? = nil,
            showAdvancedOptions: String? = nil,
            showBackButton: String? = nil,
            showDiscardAction: String? = nil,
            showHeaderActions: String? = nil,
            startingScreen: String? = nil,
            taggerSettings: Docusign.Esignature.EnvelopeViewTaggerSettings? = nil
        ) {
            self.backButtonAction = backButtonAction
            self.documentSettings = documentSettings
            self.envelopeCustomFieldSettings = envelopeCustomFieldSettings
            self.lockToken = lockToken
            self.recipientSettings = recipientSettings
            self.showAdvancedOptions = showAdvancedOptions
            self.showBackButton = showBackButton
            self.showDiscardAction = showDiscardAction
            self.showHeaderActions = showHeaderActions
            self.startingScreen = startingScreen
            self.taggerSettings = taggerSettings
        }
    }
}
