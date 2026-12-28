import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct Powerforms: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var powerforms: Docusign.Esignature.Path.Account.Powerforms { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Powerforms {
    public func list(
        count: String? = nil,
        fromDate: String? = nil,
        order: String? = nil,
        orderBy: String? = nil,
        searchFields: String? = nil,
        searchText: String? = nil,
        startPosition: String? = nil,
        toDate: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PowerFormsResponse {
        try await self.contract.accounts.powerforms.list(
            accountId: self.accountId,
            DocusignEsignatureContracts2.Accounts.Powerforms.Request.ListQuery(
                count: count,
                fromDate: fromDate,
                order: order,
                orderBy: orderBy,
                searchFields: searchFields,
                searchText: searchText,
                startPosition: startPosition,
                toDate: toDate
            )
        )
    }

    public func create(
        createdBy: String? = nil,
        createdDateTime: String? = nil,
        emailBody: String? = nil,
        emailSubject: String? = nil,
        envelopes: [Docusign.Esignature.Envelope]? = nil,
        errorDetails: Docusign.Esignature.ErrorDetails? = nil,
        instructions: String? = nil,
        isActive: String? = nil,
        lastUsed: String? = nil,
        limitUseInterval: String? = nil,
        limitUseIntervalEnabled: String? = nil,
        limitUseIntervalUnits: String? = nil,
        maxUseEnabled: String? = nil,
        name: String? = nil,
        powerFormId: String? = nil,
        powerFormUrl: String? = nil,
        recipients: [Docusign.Esignature.PowerFormRecipient]? = nil,
        senderName: String? = nil,
        senderUserId: String? = nil,
        signingMode: String? = nil,
        templateId: String? = nil,
        templateName: String? = nil,
        timesUsed: String? = nil,
        uri: String? = nil,
        usesRemaining: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PowerForm {
        try await self.contract.accounts.powerforms.create(
            accountId: self.accountId,
            DocusignEsignatureContracts2.Accounts.Powerforms.Request.Create(
                createdBy: createdBy,
                createdDateTime: createdDateTime,
                emailBody: emailBody,
                emailSubject: emailSubject,
                envelopes: envelopes,
                errorDetails: errorDetails,
                instructions: instructions,
                isActive: isActive,
                lastUsed: lastUsed,
                limitUseInterval: limitUseInterval,
                limitUseIntervalEnabled: limitUseIntervalEnabled,
                limitUseIntervalUnits: limitUseIntervalUnits,
                maxUseEnabled: maxUseEnabled,
                name: name,
                powerFormId: powerFormId,
                powerFormUrl: powerFormUrl,
                recipients: recipients,
                senderName: senderName,
                senderUserId: senderUserId,
                signingMode: signingMode,
                templateId: templateId,
                templateName: templateName,
                timesUsed: timesUsed,
                uri: uri,
                usesRemaining: usesRemaining
            )
        )
    }

    public func delete(powerForms: [Docusign.Esignature.PowerForm]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PowerFormsResponse {
        try await self.contract.accounts.powerforms.delete(accountId: self.accountId, DocusignEsignatureContracts2.Accounts.Powerforms.Request.DeleteAccountIdRequest(powerForms: powerForms))
    }
}
