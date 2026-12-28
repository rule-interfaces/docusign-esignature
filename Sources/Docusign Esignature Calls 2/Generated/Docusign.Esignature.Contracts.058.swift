public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct Powerform: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let powerFormId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func powerform(_ powerFormId: String) -> Docusign.Esignature.Path.Account.Powerform { .init(contract: contract, accountId: accountId, powerFormId: powerFormId) }
}

extension Docusign.Esignature.Path.Account.Powerform {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PowerForm {
        try await self.contract.accounts.powerforms.get(accountId: self.accountId, powerFormId: self.powerFormId)
    }

    public func update(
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
        try await self.contract.accounts.powerforms.update(
            accountId: self.accountId,
            powerFormId: self.powerFormId,
            DocusignEsignatureContracts2.Accounts.Powerforms.Request.Update(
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

    public func delete() async throws(Docusign.Esignature.Failure) { try await self.contract.accounts.powerforms.delete(accountId: self.accountId, powerFormId: self.powerFormId) }
}
