public import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account {
    public struct Envelopes: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var envelopes: Docusign.Esignature.Path.Account.Envelopes { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Envelopes {
    public func list(
        acStatus: String? = nil,
        block: String? = nil,
        cdseMode: String? = nil,
        continuationToken: String? = nil,
        count: String? = nil,
        customField: String? = nil,
        email: String? = nil,
        envelopeIds: String? = nil,
        exclude: String? = nil,
        folderIds: String? = nil,
        folderTypes: String? = nil,
        fromDate: String? = nil,
        fromToStatus: String? = nil,
        include: String? = nil,
        includePurgeInformation: String? = nil,
        intersectingFolderIds: String? = nil,
        lastQueriedDate: String? = nil,
        order: String? = nil,
        orderBy: String? = nil,
        powerformids: String? = nil,
        queryBudget: String? = nil,
        requesterDateFormat: String? = nil,
        searchMode: String? = nil,
        searchText: String? = nil,
        startPosition: String? = nil,
        status: String? = nil,
        toDate: String? = nil,
        transactionIds: String? = nil,
        userFilter: String? = nil,
        userId: String? = nil,
        userName: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopesInformation {
        try await self.contract.accounts.envelopes.list(
            accountId: self.accountId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Request.ListQuery(
                acStatus: acStatus,
                block: block,
                cdseMode: cdseMode,
                continuationToken: continuationToken,
                count: count,
                customField: customField,
                email: email,
                envelopeIds: envelopeIds,
                exclude: exclude,
                folderIds: folderIds,
                folderTypes: folderTypes,
                fromDate: fromDate,
                fromToStatus: fromToStatus,
                include: include,
                includePurgeInformation: includePurgeInformation,
                intersectingFolderIds: intersectingFolderIds,
                lastQueriedDate: lastQueriedDate,
                order: order,
                orderBy: orderBy,
                powerformids: powerformids,
                queryBudget: queryBudget,
                requesterDateFormat: requesterDateFormat,
                searchMode: searchMode,
                searchText: searchText,
                startPosition: startPosition,
                status: status,
                toDate: toDate,
                transactionIds: transactionIds,
                userFilter: userFilter,
                userId: userId,
                userName: userName
            )
        )
    }

    public func create(
        _ query: DocusignEsignatureContracts1.Accounts.Envelopes.Request.CreateQuery,
        _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Request.Create
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeSummary {
        try await self.contract.accounts.envelopes.create(accountId: self.accountId, query, request)
    }
}
