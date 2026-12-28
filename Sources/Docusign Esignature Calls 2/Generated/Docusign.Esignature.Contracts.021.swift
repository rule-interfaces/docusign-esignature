public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Envelope.Views {
    public struct Edit: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Views {
    public var edit: Docusign.Esignature.Path.Account.Envelope.Views.Edit { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}

extension Docusign.Esignature.Path.Account.Envelope.Views.Edit {
    public func create(
        returnUrl: String? = nil,
        settings: Docusign.Esignature.EnvelopeViewSettings? = nil,
        viewAccess: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeViews {
        try await self.contract.accounts.envelopes.views.edit.create(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Views.Edit.Request.Create(returnUrl: returnUrl, settings: settings, viewAccess: viewAccess)
        )
    }
}
