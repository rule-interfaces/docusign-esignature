import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts2.Accounts.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tabs: Tabs.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TabAccountSettings
            func update(
                accountId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Settings.Tabs.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TabAccountSettings
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings.Tabs: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Settings.Tabs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "settings/tabs"
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings.Tabs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "settings/tabs"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Settings.Tabs.Request.Update.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings.Tabs {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Settings.Tabs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("allowTabOrder")
        public var allowTabOrder: String?
        @Named("allowTabOrderMetadata")
        public var allowTabOrderMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("approveDeclineTabsEnabled")
        public var approveDeclineTabsEnabled: String?
        @Named("approveDeclineTabsMetadata")
        public var approveDeclineTabsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("calculatedFieldsEnabled")
        public var calculatedFieldsEnabled: String?
        @Named("calculatedFieldsMetadata")
        public var calculatedFieldsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("checkboxTabsEnabled")
        public var checkboxTabsEnabled: String?
        @Named("checkBoxTabsMetadata")
        public var checkBoxTabsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("dataFieldRegexEnabled")
        public var dataFieldRegexEnabled: String?
        @Named("dataFieldRegexMetadata")
        public var dataFieldRegexMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("dataFieldSizeEnabled")
        public var dataFieldSizeEnabled: String?
        @Named("dataFieldSizeMetadata")
        public var dataFieldSizeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("drawTabsEnabled")
        public var drawTabsEnabled: String?
        @Named("drawTabsMetadata")
        public var drawTabsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("enableTabAgreementDetails")
        public var enableTabAgreementDetails: String?
        @Named("enableTabAgreementDetailsMetadata")
        public var enableTabAgreementDetailsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("firstLastEmailTabsEnabled")
        public var firstLastEmailTabsEnabled: String?
        @Named("firstLastEmailTabsMetadata")
        public var firstLastEmailTabsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("listTabsEnabled")
        public var listTabsEnabled: String?
        @Named("listTabsMetadata")
        public var listTabsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("noteTabsEnabled")
        public var noteTabsEnabled: String?
        @Named("noteTabsMetadata")
        public var noteTabsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("numericalTabsEnabled")
        public var numericalTabsEnabled: String?
        @Named("numericalTabsMetadata")
        public var numericalTabsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("prefillTabsEnabled")
        public var prefillTabsEnabled: String?
        @Named("prefillTabsMetadata")
        public var prefillTabsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("radioTabsEnabled")
        public var radioTabsEnabled: String?
        @Named("radioTabsMetadata")
        public var radioTabsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("savingCustomTabsEnabled")
        public var savingCustomTabsEnabled: String?
        @Named("savingCustomTabsMetadata")
        public var savingCustomTabsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("senderToChangeTabAssignmentsEnabled")
        public var senderToChangeTabAssignmentsEnabled: String?
        @Named("senderToChangeTabAssignmentsMetadata")
        public var senderToChangeTabAssignmentsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("sharedCustomTabsEnabled")
        public var sharedCustomTabsEnabled: String?
        @Named("sharedCustomTabsMetadata")
        public var sharedCustomTabsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("tabDataLabelEnabled")
        public var tabDataLabelEnabled: String?
        @Named("tabDataLabelMetadata")
        public var tabDataLabelMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("tabLocationEnabled")
        public var tabLocationEnabled: String?
        @Named("tabLocationMetadata")
        public var tabLocationMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("tabLockingEnabled")
        public var tabLockingEnabled: String?
        @Named("tabLockingMetadata")
        public var tabLockingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("tabScaleEnabled")
        public var tabScaleEnabled: String?
        @Named("tabScaleMetadata")
        public var tabScaleMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("tabTextFormattingEnabled")
        public var tabTextFormattingEnabled: String?
        @Named("tabTextFormattingMetadata")
        public var tabTextFormattingMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("textTabsEnabled")
        public var textTabsEnabled: String?
        @Named("textTabsMetadata")
        public var textTabsMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("uriTabsEnabled")
        public var uriTabsEnabled: String?
        @Named("uriTabsMetadata")
        public var uriTabsMetadata: Docusign.Esignature.SettingsMetadata?

        @inline(never)
        public init(
            allowTabOrder: String? = nil,
            allowTabOrderMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            approveDeclineTabsEnabled: String? = nil,
            approveDeclineTabsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            calculatedFieldsEnabled: String? = nil,
            calculatedFieldsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            checkboxTabsEnabled: String? = nil,
            checkBoxTabsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            dataFieldRegexEnabled: String? = nil,
            dataFieldRegexMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            dataFieldSizeEnabled: String? = nil,
            dataFieldSizeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            drawTabsEnabled: String? = nil,
            drawTabsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            enableTabAgreementDetails: String? = nil,
            enableTabAgreementDetailsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            firstLastEmailTabsEnabled: String? = nil,
            firstLastEmailTabsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            listTabsEnabled: String? = nil,
            listTabsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            noteTabsEnabled: String? = nil,
            noteTabsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            numericalTabsEnabled: String? = nil,
            numericalTabsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            prefillTabsEnabled: String? = nil,
            prefillTabsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            radioTabsEnabled: String? = nil,
            radioTabsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            savingCustomTabsEnabled: String? = nil,
            savingCustomTabsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            senderToChangeTabAssignmentsEnabled: String? = nil,
            senderToChangeTabAssignmentsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            sharedCustomTabsEnabled: String? = nil,
            sharedCustomTabsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            tabDataLabelEnabled: String? = nil,
            tabDataLabelMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            tabLocationEnabled: String? = nil,
            tabLocationMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            tabLockingEnabled: String? = nil,
            tabLockingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            tabScaleEnabled: String? = nil,
            tabScaleMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            tabTextFormattingEnabled: String? = nil,
            tabTextFormattingMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            textTabsEnabled: String? = nil,
            textTabsMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            uriTabsEnabled: String? = nil,
            uriTabsMetadata: Docusign.Esignature.SettingsMetadata? = nil
        ) {
            self.allowTabOrder = allowTabOrder
            self.allowTabOrderMetadata = allowTabOrderMetadata
            self.approveDeclineTabsEnabled = approveDeclineTabsEnabled
            self.approveDeclineTabsMetadata = approveDeclineTabsMetadata
            self.calculatedFieldsEnabled = calculatedFieldsEnabled
            self.calculatedFieldsMetadata = calculatedFieldsMetadata
            self.checkboxTabsEnabled = checkboxTabsEnabled
            self.checkBoxTabsMetadata = checkBoxTabsMetadata
            self.dataFieldRegexEnabled = dataFieldRegexEnabled
            self.dataFieldRegexMetadata = dataFieldRegexMetadata
            self.dataFieldSizeEnabled = dataFieldSizeEnabled
            self.dataFieldSizeMetadata = dataFieldSizeMetadata
            self.drawTabsEnabled = drawTabsEnabled
            self.drawTabsMetadata = drawTabsMetadata
            self.enableTabAgreementDetails = enableTabAgreementDetails
            self.enableTabAgreementDetailsMetadata = enableTabAgreementDetailsMetadata
            self.firstLastEmailTabsEnabled = firstLastEmailTabsEnabled
            self.firstLastEmailTabsMetadata = firstLastEmailTabsMetadata
            self.listTabsEnabled = listTabsEnabled
            self.listTabsMetadata = listTabsMetadata
            self.noteTabsEnabled = noteTabsEnabled
            self.noteTabsMetadata = noteTabsMetadata
            self.numericalTabsEnabled = numericalTabsEnabled
            self.numericalTabsMetadata = numericalTabsMetadata
            self.prefillTabsEnabled = prefillTabsEnabled
            self.prefillTabsMetadata = prefillTabsMetadata
            self.radioTabsEnabled = radioTabsEnabled
            self.radioTabsMetadata = radioTabsMetadata
            self.savingCustomTabsEnabled = savingCustomTabsEnabled
            self.savingCustomTabsMetadata = savingCustomTabsMetadata
            self.senderToChangeTabAssignmentsEnabled = senderToChangeTabAssignmentsEnabled
            self.senderToChangeTabAssignmentsMetadata = senderToChangeTabAssignmentsMetadata
            self.sharedCustomTabsEnabled = sharedCustomTabsEnabled
            self.sharedCustomTabsMetadata = sharedCustomTabsMetadata
            self.tabDataLabelEnabled = tabDataLabelEnabled
            self.tabDataLabelMetadata = tabDataLabelMetadata
            self.tabLocationEnabled = tabLocationEnabled
            self.tabLocationMetadata = tabLocationMetadata
            self.tabLockingEnabled = tabLockingEnabled
            self.tabLockingMetadata = tabLockingMetadata
            self.tabScaleEnabled = tabScaleEnabled
            self.tabScaleMetadata = tabScaleMetadata
            self.tabTextFormattingEnabled = tabTextFormattingEnabled
            self.tabTextFormattingMetadata = tabTextFormattingMetadata
            self.textTabsEnabled = textTabsEnabled
            self.textTabsMetadata = textTabsMetadata
            self.uriTabsEnabled = uriTabsEnabled
            self.uriTabsMetadata = uriTabsMetadata
        }
    }
}
