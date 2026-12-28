import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account.Envelopes {
    public struct TransferRules: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelopes {
    public var transferRules: Docusign.Esignature.Path.Account.Envelopes.TransferRules { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Envelopes.TransferRules {
    public func list(count: String? = nil, startPosition: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeTransferRuleInformation {
        try await self.contract.accounts.envelopes.transferRules.list(
            accountId: self.accountId,
            DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.Request.ListQuery(count: count, startPosition: startPosition)
        )
    }

    public func create(
        carbonCopyOriginalOwner: String? = nil,
        enabled: String? = nil,
        envelopeTransferRuleId: String? = nil,
        eventType: String? = nil,
        fromGroups: [Docusign.Esignature.Group]? = nil,
        fromUsers: [Docusign.Esignature.UserInformation]? = nil,
        modifiedDate: String? = nil,
        modifiedUser: Docusign.Esignature.UserInformation? = nil,
        toFolder: Docusign.Esignature.Folder? = nil,
        toUser: Docusign.Esignature.UserInformation? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeTransferRuleInformation {
        try await self.contract.accounts.envelopes.transferRules.create(
            accountId: self.accountId,
            DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.Request.Create(
                carbonCopyOriginalOwner: carbonCopyOriginalOwner,
                enabled: enabled,
                envelopeTransferRuleId: envelopeTransferRuleId,
                eventType: eventType,
                fromGroups: fromGroups,
                fromUsers: fromUsers,
                modifiedDate: modifiedDate,
                modifiedUser: modifiedUser,
                toFolder: toFolder,
                toUser: toUser
            )
        )
    }

    public func update(
        endPosition: String? = nil,
        envelopeTransferRules: [Docusign.Esignature.EnvelopeTransferRule]? = nil,
        nextUri: String? = nil,
        previousUri: String? = nil,
        resultSetSize: String? = nil,
        startPosition: String? = nil,
        totalSetSize: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeTransferRuleInformation {
        try await self.contract.accounts.envelopes.transferRules.update(
            accountId: self.accountId,
            DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.Request.UpdateAccountIdRequest(
                endPosition: endPosition,
                envelopeTransferRules: envelopeTransferRules,
                nextUri: nextUri,
                previousUri: previousUri,
                resultSetSize: resultSetSize,
                startPosition: startPosition,
                totalSetSize: totalSetSize
            )
        )
    }
}
