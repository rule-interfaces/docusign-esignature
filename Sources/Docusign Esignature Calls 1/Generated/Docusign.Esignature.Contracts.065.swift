import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account.Envelopes {
    public struct TransferRule: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeTransferRuleId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelopes {
    public func transferRule(_ envelopeTransferRuleId: String) -> Docusign.Esignature.Path.Account.Envelopes.TransferRule {
        .init(contract: contract, accountId: accountId, envelopeTransferRuleId: envelopeTransferRuleId)
    }
}

extension Docusign.Esignature.Path.Account.Envelopes.TransferRule {
    public func update(
        carbonCopyOriginalOwner: String? = nil,
        enabled: String? = nil,
        envelopeTransferRuleId: String? = nil,
        eventType: String? = nil,
        fromGroup: Docusign.Esignature.Group? = nil,
        fromUser: Docusign.Esignature.UserInformation? = nil,
        modifiedDate: String? = nil,
        modifiedUser: Docusign.Esignature.UserInformation? = nil,
        toFolder: Docusign.Esignature.Folder? = nil,
        toUser: Docusign.Esignature.UserInformation? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeTransferRule {
        try await self.contract.accounts.envelopes.transferRules.update(
            accountId: self.accountId,
            envelopeTransferRuleId: self.envelopeTransferRuleId,
            DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.Request.UpdateAccountIdEnvelopeTransferRuleId(
                carbonCopyOriginalOwner: carbonCopyOriginalOwner,
                enabled: enabled,
                envelopeTransferRuleId: envelopeTransferRuleId,
                eventType: eventType,
                fromGroup: fromGroup,
                fromUser: fromUser,
                modifiedDate: modifiedDate,
                modifiedUser: modifiedUser,
                toFolder: toFolder,
                toUser: toUser
            )
        )
    }

    public func delete() async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.envelopes.transferRules.delete(accountId: self.accountId, envelopeTransferRuleId: self.envelopeTransferRuleId)
    }
}
