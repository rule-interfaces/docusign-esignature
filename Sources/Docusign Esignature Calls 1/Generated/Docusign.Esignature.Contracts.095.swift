import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Views {
    public struct Console: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account.Views {
    public var console: Docusign.Esignature.Path.Account.Views.Console { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Views.Console {
    public func create(envelopeId: String? = nil, returnUrl: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeViews {
        try await self.contract.accounts.views.console.create(
            accountId: self.accountId,
            DocusignEsignatureContracts3.Accounts.Views.Console.Request.Create(envelopeId: envelopeId, returnUrl: returnUrl)
        )
    }
}
