import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path.Account {
    public struct TabDefinitions: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var tabDefinitions: Docusign.Esignature.Path.Account.TabDefinitions { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.TabDefinitions {
    public func list(customTabOnly: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TabMetadataList {
        try await self.contract.accounts.tabDefinitions.list(accountId: self.accountId, DocusignEsignatureContracts2.Accounts.TabDefinitions.Request.ListQuery(customTabOnly: customTabOnly))
    }

    public func create(
        anchor: String? = nil,
        anchorCaseSensitive: String? = nil,
        anchorHorizontalAlignment: String? = nil,
        anchorIgnoreIfNotPresent: String? = nil,
        anchorMatchWholeWord: String? = nil,
        anchorUnits: String? = nil,
        anchorXOffset: String? = nil,
        anchorYOffset: String? = nil,
        bold: String? = nil,
        collaborative: String? = nil,
        concealValueOnDocument: String? = nil,
        createdByDisplayName: String? = nil,
        createdByUserId: String? = nil,
        customTabId: String? = nil,
        disableAutoSize: String? = nil,
        editable: String? = nil,
        font: String? = nil,
        fontColor: String? = nil,
        fontSize: String? = nil,
        height: String? = nil,
        includedInEmail: String? = nil,
        initialValue: String? = nil,
        italic: String? = nil,
        items: [String]? = nil,
        lastModified: String? = nil,
        lastModifiedByDisplayName: String? = nil,
        lastModifiedByUserId: String? = nil,
        localePolicy: Docusign.Esignature.LocalePolicyTab? = nil,
        locked: String? = nil,
        maximumLength: String? = nil,
        maxNumericalValue: String? = nil,
        mergeField: Docusign.Esignature.MergeField? = nil,
        minNumericalValue: String? = nil,
        name: String? = nil,
        numericalValue: String? = nil,
        paymentItemCode: String? = nil,
        paymentItemDescription: String? = nil,
        paymentItemName: String? = nil,
        requireAll: String? = nil,
        required: String? = nil,
        requireInitialOnSharedChange: String? = nil,
        scaleValue: String? = nil,
        selected: String? = nil,
        shared: String? = nil,
        signatureProviderId: String? = nil,
        stampType: String? = nil,
        stampTypeMetadata: Docusign.Esignature.PropertyMetadata? = nil,
        tabLabel: String? = nil,
        type: String? = nil,
        underline: String? = nil,
        validationMessage: String? = nil,
        validationPattern: String? = nil,
        validationType: String? = nil,
        width: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TabMetadata {
        try await self.contract.accounts.tabDefinitions.create(
            accountId: self.accountId,
            DocusignEsignatureContracts2.Accounts.TabDefinitions.Request.Create(
                anchor: anchor,
                anchorCaseSensitive: anchorCaseSensitive,
                anchorHorizontalAlignment: anchorHorizontalAlignment,
                anchorIgnoreIfNotPresent: anchorIgnoreIfNotPresent,
                anchorMatchWholeWord: anchorMatchWholeWord,
                anchorUnits: anchorUnits,
                anchorXOffset: anchorXOffset,
                anchorYOffset: anchorYOffset,
                bold: bold,
                collaborative: collaborative,
                concealValueOnDocument: concealValueOnDocument,
                createdByDisplayName: createdByDisplayName,
                createdByUserId: createdByUserId,
                customTabId: customTabId,
                disableAutoSize: disableAutoSize,
                editable: editable,
                font: font,
                fontColor: fontColor,
                fontSize: fontSize,
                height: height,
                includedInEmail: includedInEmail,
                initialValue: initialValue,
                italic: italic,
                items: items,
                lastModified: lastModified,
                lastModifiedByDisplayName: lastModifiedByDisplayName,
                lastModifiedByUserId: lastModifiedByUserId,
                localePolicy: localePolicy,
                locked: locked,
                maximumLength: maximumLength,
                maxNumericalValue: maxNumericalValue,
                mergeField: mergeField,
                minNumericalValue: minNumericalValue,
                name: name,
                numericalValue: numericalValue,
                paymentItemCode: paymentItemCode,
                paymentItemDescription: paymentItemDescription,
                paymentItemName: paymentItemName,
                requireAll: requireAll,
                required: required,
                requireInitialOnSharedChange: requireInitialOnSharedChange,
                scaleValue: scaleValue,
                selected: selected,
                shared: shared,
                signatureProviderId: signatureProviderId,
                stampType: stampType,
                stampTypeMetadata: stampTypeMetadata,
                tabLabel: tabLabel,
                type: type,
                underline: underline,
                validationMessage: validationMessage,
                validationPattern: validationPattern,
                validationType: validationType,
                width: width
            )
        )
    }
}
