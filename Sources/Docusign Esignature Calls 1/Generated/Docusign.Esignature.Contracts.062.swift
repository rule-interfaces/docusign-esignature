import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Envelopes {
    public struct Shared: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelopes {
    public var shared: Docusign.Esignature.Path.Account.Envelopes.Shared { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Envelopes.Shared {
    public func list(
        count: String? = nil,
        fromDate: String? = nil,
        include: String? = nil,
        order: String? = nil,
        orderBy: String? = nil,
        searchText: String? = nil,
        startPosition: String? = nil,
        status: String? = nil,
        toDate: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopesInformation {
        try await self.contract.accounts.envelopes.shared.list(
            accountId: self.accountId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Shared.Request.ListQuery(
                count: count,
                fromDate: fromDate,
                include: include,
                order: order,
                orderBy: orderBy,
                searchText: searchText,
                startPosition: startPosition,
                status: status,
                toDate: toDate
            )
        )
    }
}
