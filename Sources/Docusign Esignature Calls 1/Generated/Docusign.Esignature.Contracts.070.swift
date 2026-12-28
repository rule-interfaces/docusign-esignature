import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account {
    public struct PaymentGatewayAccounts: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var paymentGatewayAccounts: Docusign.Esignature.Path.Account.PaymentGatewayAccounts { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.PaymentGatewayAccounts {
    public func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PaymentGatewayAccountsInfo {
        try await self.contract.accounts.paymentGatewayAccounts.list(accountId: self.accountId)
    }
}
