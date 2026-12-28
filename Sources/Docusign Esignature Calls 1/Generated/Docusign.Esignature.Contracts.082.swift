import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Settings {
    public struct Tabs: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account.Settings {
    public var tabs: Docusign.Esignature.Path.Account.Settings.Tabs { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Settings.Tabs {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TabAccountSettings { try await self.contract.accounts.settings.tabs.get(accountId: self.accountId) }

    public func update(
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
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TabAccountSettings {
        try await self.contract.accounts.settings.tabs.update(
            accountId: self.accountId,
            DocusignEsignatureContracts2.Accounts.Settings.Tabs.Request.Update(
                allowTabOrder: allowTabOrder,
                allowTabOrderMetadata: allowTabOrderMetadata,
                approveDeclineTabsEnabled: approveDeclineTabsEnabled,
                approveDeclineTabsMetadata: approveDeclineTabsMetadata,
                calculatedFieldsEnabled: calculatedFieldsEnabled,
                calculatedFieldsMetadata: calculatedFieldsMetadata,
                checkboxTabsEnabled: checkboxTabsEnabled,
                checkBoxTabsMetadata: checkBoxTabsMetadata,
                dataFieldRegexEnabled: dataFieldRegexEnabled,
                dataFieldRegexMetadata: dataFieldRegexMetadata,
                dataFieldSizeEnabled: dataFieldSizeEnabled,
                dataFieldSizeMetadata: dataFieldSizeMetadata,
                drawTabsEnabled: drawTabsEnabled,
                drawTabsMetadata: drawTabsMetadata,
                enableTabAgreementDetails: enableTabAgreementDetails,
                enableTabAgreementDetailsMetadata: enableTabAgreementDetailsMetadata,
                firstLastEmailTabsEnabled: firstLastEmailTabsEnabled,
                firstLastEmailTabsMetadata: firstLastEmailTabsMetadata,
                listTabsEnabled: listTabsEnabled,
                listTabsMetadata: listTabsMetadata,
                noteTabsEnabled: noteTabsEnabled,
                noteTabsMetadata: noteTabsMetadata,
                numericalTabsEnabled: numericalTabsEnabled,
                numericalTabsMetadata: numericalTabsMetadata,
                prefillTabsEnabled: prefillTabsEnabled,
                prefillTabsMetadata: prefillTabsMetadata,
                radioTabsEnabled: radioTabsEnabled,
                radioTabsMetadata: radioTabsMetadata,
                savingCustomTabsEnabled: savingCustomTabsEnabled,
                savingCustomTabsMetadata: savingCustomTabsMetadata,
                senderToChangeTabAssignmentsEnabled: senderToChangeTabAssignmentsEnabled,
                senderToChangeTabAssignmentsMetadata: senderToChangeTabAssignmentsMetadata,
                sharedCustomTabsEnabled: sharedCustomTabsEnabled,
                sharedCustomTabsMetadata: sharedCustomTabsMetadata,
                tabDataLabelEnabled: tabDataLabelEnabled,
                tabDataLabelMetadata: tabDataLabelMetadata,
                tabLocationEnabled: tabLocationEnabled,
                tabLocationMetadata: tabLocationMetadata,
                tabLockingEnabled: tabLockingEnabled,
                tabLockingMetadata: tabLockingMetadata,
                tabScaleEnabled: tabScaleEnabled,
                tabScaleMetadata: tabScaleMetadata,
                tabTextFormattingEnabled: tabTextFormattingEnabled,
                tabTextFormattingMetadata: tabTextFormattingMetadata,
                textTabsEnabled: textTabsEnabled,
                textTabsMetadata: textTabsMetadata,
                uriTabsEnabled: uriTabsEnabled,
                uriTabsMetadata: uriTabsMetadata
            )
        )
    }
}
