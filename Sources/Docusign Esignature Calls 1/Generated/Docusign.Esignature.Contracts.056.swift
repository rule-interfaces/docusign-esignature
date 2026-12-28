import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account.Connect {
    public struct Log: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let logId: String
    }
}

extension Docusign.Esignature.Path.Account.Connect {
    public func log(_ logId: String) -> Docusign.Esignature.Path.Account.Connect.Log { .init(contract: contract, accountId: accountId, logId: logId) }
}

extension Docusign.Esignature.Path.Account.Connect.Log {
    public func get(additionalInfo: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConnectLog {
        try await self.contract.accounts.connect.logs.get(
            accountId: self.accountId,
            logId: self.logId,
            DocusignEsignatureContracts1.Accounts.Connect.Logs.Request.GetAccountIdLogIdQuery(additionalInfo: additionalInfo)
        )
    }

    public func delete() async throws(Docusign.Esignature.Failure) { try await self.contract.accounts.connect.logs.delete(accountId: self.accountId, logId: self.logId) }
}
