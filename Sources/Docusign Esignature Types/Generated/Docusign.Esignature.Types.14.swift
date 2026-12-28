import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import Docusign_Esignature_Types_3
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrefillTabs: Hashable, Sendable, JSON.Coded {
        @Named("checkboxTabs")
        public var checkboxTabs: [Docusign.Esignature.Checkbox]?
        @Named("dateTabs")
        public var dateTabs: [Docusign.Esignature.Date]?
        @Named("emailTabs")
        public var emailTabs: [Docusign.Esignature.Email]?
        @Named("numberTabs")
        public var numberTabs: [Docusign.Esignature.Number]?
        @Named("radioGroupTabs")
        public var radioGroupTabs: [Docusign.Esignature.RadioGroup]?
        @Named("senderCompanyTabs")
        public var senderCompanyTabs: [Docusign.Esignature.SenderCompany]?
        @Named("senderNameTabs")
        public var senderNameTabs: [Docusign.Esignature.SenderName]?
        @Named("ssnTabs")
        public var ssnTabs: [Docusign.Esignature.Ssn]?
        @Named("tabGroups")
        public var tabGroups: [Docusign.Esignature.TabGroup]?
        @Named("textTabs")
        public var textTabs: [Docusign.Esignature.Text]?
        @Named("zipTabs")
        public var zipTabs: [Docusign.Esignature.Zip]?

        public init(
            checkboxTabs: [Docusign.Esignature.Checkbox]? = nil,
            dateTabs: [Docusign.Esignature.Date]? = nil,
            emailTabs: [Docusign.Esignature.Email]? = nil,
            numberTabs: [Docusign.Esignature.Number]? = nil,
            radioGroupTabs: [Docusign.Esignature.RadioGroup]? = nil,
            senderCompanyTabs: [Docusign.Esignature.SenderCompany]? = nil,
            senderNameTabs: [Docusign.Esignature.SenderName]? = nil,
            ssnTabs: [Docusign.Esignature.Ssn]? = nil,
            tabGroups: [Docusign.Esignature.TabGroup]? = nil,
            textTabs: [Docusign.Esignature.Text]? = nil,
            zipTabs: [Docusign.Esignature.Zip]? = nil
        ) {
            self.checkboxTabs = checkboxTabs
            self.dateTabs = dateTabs
            self.emailTabs = emailTabs
            self.numberTabs = numberTabs
            self.radioGroupTabs = radioGroupTabs
            self.senderCompanyTabs = senderCompanyTabs
            self.senderNameTabs = senderNameTabs
            self.ssnTabs = ssnTabs
            self.tabGroups = tabGroups
            self.textTabs = textTabs
            self.zipTabs = zipTabs
        }
    }
}
