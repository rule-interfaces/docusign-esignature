import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Connect {
    public struct Failures: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account.Connect {
    public var failures: Docusign.Esignature.Path.Account.Connect.Failures { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Connect.Failures {
    public func get(fromDate: String? = nil, toDate: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConnectLogs {
        try await self.contract.accounts.connect.failures.get(accountId: self.accountId, DocusignEsignatureContracts1.Accounts.Connect.Failures.Request.GetQuery(fromDate: fromDate, toDate: toDate))
    }
}
