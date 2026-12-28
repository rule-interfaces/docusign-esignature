import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path.Account {
    public struct SigningGroups: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var signingGroups: Docusign.Esignature.Path.Account.SigningGroups { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.SigningGroups {
    public func list(groupType: String? = nil, includeUsers: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.SigningGroupInformation {
        try await self.contract.accounts.signingGroups.list(
            accountId: self.accountId,
            DocusignEsignatureContracts2.Accounts.SigningGroups.Request.ListQuery(groupType: groupType, includeUsers: includeUsers)
        )
    }

    public func create(groups: [Docusign.Esignature.SigningGroup]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.SigningGroupInformation {
        try await self.contract.accounts.signingGroups.create(accountId: self.accountId, DocusignEsignatureContracts2.Accounts.SigningGroups.Request.Create(groups: groups))
    }

    public func update(groups: [Docusign.Esignature.SigningGroup]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.SigningGroupInformation {
        try await self.contract.accounts.signingGroups.update(accountId: self.accountId, DocusignEsignatureContracts2.Accounts.SigningGroups.Request.UpdateAccountIdRequest(groups: groups))
    }

    public func delete(groups: [Docusign.Esignature.SigningGroup]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.SigningGroupInformation {
        try await self.contract.accounts.signingGroups.delete(accountId: self.accountId, DocusignEsignatureContracts2.Accounts.SigningGroups.Request.Delete(groups: groups))
    }
}
