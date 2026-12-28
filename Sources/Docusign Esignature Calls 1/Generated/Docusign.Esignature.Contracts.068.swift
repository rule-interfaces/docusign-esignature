import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account {
    public struct Groups: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var groups: Docusign.Esignature.Path.Account.Groups { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Groups {
    public func list(
        count: String? = nil,
        groupType: String? = nil,
        includeUsercount: String? = nil,
        searchText: String? = nil,
        startPosition: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.GroupInformation {
        try await self.contract.accounts.groups.list(
            accountId: self.accountId,
            DocusignEsignatureContracts2.Accounts.Groups.Request.ListQuery(count: count, groupType: groupType, includeUsercount: includeUsercount, searchText: searchText, startPosition: startPosition)
        )
    }

    public func create(
        endPosition: String? = nil,
        groups: [Docusign.Esignature.Group]? = nil,
        nextUri: String? = nil,
        previousUri: String? = nil,
        resultSetSize: String? = nil,
        startPosition: String? = nil,
        totalSetSize: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.GroupInformation {
        try await self.contract.accounts.groups.create(
            accountId: self.accountId,
            DocusignEsignatureContracts2.Accounts.Groups.Request.Create(
                endPosition: endPosition,
                groups: groups,
                nextUri: nextUri,
                previousUri: previousUri,
                resultSetSize: resultSetSize,
                startPosition: startPosition,
                totalSetSize: totalSetSize
            )
        )
    }

    public func update(
        endPosition: String? = nil,
        groups: [Docusign.Esignature.Group]? = nil,
        nextUri: String? = nil,
        previousUri: String? = nil,
        resultSetSize: String? = nil,
        startPosition: String? = nil,
        totalSetSize: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.GroupInformation {
        try await self.contract.accounts.groups.update(
            accountId: self.accountId,
            DocusignEsignatureContracts2.Accounts.Groups.Request.Update(
                endPosition: endPosition,
                groups: groups,
                nextUri: nextUri,
                previousUri: previousUri,
                resultSetSize: resultSetSize,
                startPosition: startPosition,
                totalSetSize: totalSetSize
            )
        )
    }

    public func delete(
        endPosition: String? = nil,
        groups: [Docusign.Esignature.Group]? = nil,
        nextUri: String? = nil,
        previousUri: String? = nil,
        resultSetSize: String? = nil,
        startPosition: String? = nil,
        totalSetSize: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.GroupInformation {
        try await self.contract.accounts.groups.delete(
            accountId: self.accountId,
            DocusignEsignatureContracts2.Accounts.Groups.Request.Delete(
                endPosition: endPosition,
                groups: groups,
                nextUri: nextUri,
                previousUri: previousUri,
                resultSetSize: resultSetSize,
                startPosition: startPosition,
                totalSetSize: totalSetSize
            )
        )
    }
}
