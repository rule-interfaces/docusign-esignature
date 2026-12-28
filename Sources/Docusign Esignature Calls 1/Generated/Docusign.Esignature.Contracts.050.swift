import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Connect {
    public struct Logs: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account.Connect {
    public var logs: Docusign.Esignature.Path.Account.Connect.Logs { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Connect.Logs {
    public func get(fromDate: String? = nil, toDate: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConnectLogs {
        try await self.contract.accounts.connect.logs.get(accountId: self.accountId, DocusignEsignatureContracts1.Accounts.Connect.Logs.Request.GetAccountIdQuery(fromDate: fromDate, toDate: toDate))
    }

    public func delete() async throws(Docusign.Esignature.Failure) { try await self.contract.accounts.connect.logs.delete(accountId: self.accountId) }
}
