import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopeViewSettings: Hashable, Sendable, JSON.Coded {
        @Named("backButtonAction")
        public var backButtonAction: String?
        @Named("documentSettings")
        public var documentSettings: Docusign.Esignature.EnvelopeViewDocumentSettings?
        @Named("envelopeCustomFieldSettings")
        public var envelopeCustomFieldSettings: Docusign.Esignature.EnvelopeViewEnvelopeCustomFieldSettings?
        @Named("lockToken")
        public var lockToken: String?
        @Named("recipientSettings")
        public var recipientSettings: Docusign.Esignature.EnvelopeViewRecipientSettings?
        @Named("sendButtonAction")
        public var sendButtonAction: String?
        @Named("showAdvancedOptions")
        public var showAdvancedOptions: String?
        @Named("showBackButton")
        public var showBackButton: String?
        @Named("showDiscardAction")
        public var showDiscardAction: String?
        @Named("showHeaderActions")
        public var showHeaderActions: String?
        @Named("showSignNow")
        public var showSignNow: String?
        @Named("startingScreen")
        public var startingScreen: String?
        @Named("taggerSettings")
        public var taggerSettings: Docusign.Esignature.EnvelopeViewTaggerSettings?
        @Named("templateSettings")
        public var templateSettings: Docusign.Esignature.EnvelopeViewTemplateSettings?

        public init(
            backButtonAction: String? = nil,
            documentSettings: Docusign.Esignature.EnvelopeViewDocumentSettings? = nil,
            envelopeCustomFieldSettings: Docusign.Esignature.EnvelopeViewEnvelopeCustomFieldSettings? = nil,
            lockToken: String? = nil,
            recipientSettings: Docusign.Esignature.EnvelopeViewRecipientSettings? = nil,
            sendButtonAction: String? = nil,
            showAdvancedOptions: String? = nil,
            showBackButton: String? = nil,
            showDiscardAction: String? = nil,
            showHeaderActions: String? = nil,
            showSignNow: String? = nil,
            startingScreen: String? = nil,
            taggerSettings: Docusign.Esignature.EnvelopeViewTaggerSettings? = nil,
            templateSettings: Docusign.Esignature.EnvelopeViewTemplateSettings? = nil
        ) {
            self.backButtonAction = backButtonAction
            self.documentSettings = documentSettings
            self.envelopeCustomFieldSettings = envelopeCustomFieldSettings
            self.lockToken = lockToken
            self.recipientSettings = recipientSettings
            self.sendButtonAction = sendButtonAction
            self.showAdvancedOptions = showAdvancedOptions
            self.showBackButton = showBackButton
            self.showDiscardAction = showDiscardAction
            self.showHeaderActions = showHeaderActions
            self.showSignNow = showSignNow
            self.startingScreen = startingScreen
            self.taggerSettings = taggerSettings
            self.templateSettings = templateSettings
        }
    }
}
