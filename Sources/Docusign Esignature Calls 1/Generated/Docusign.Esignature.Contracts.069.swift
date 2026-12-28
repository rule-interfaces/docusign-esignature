import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path.Account {
    public struct IdentityVerification: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var identityVerification: Docusign.Esignature.Path.Account.IdentityVerification { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.IdentityVerification {
    public func list(identityVerificationWorkflowStatus: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountIdentityVerificationResponse {
        try await self.contract.accounts.identityVerification.list(
            accountId: self.accountId,
            DocusignEsignatureContracts2.Accounts.IdentityVerification.Request.ListQuery(identityVerificationWorkflowStatus: identityVerificationWorkflowStatus)
        )
    }
}
