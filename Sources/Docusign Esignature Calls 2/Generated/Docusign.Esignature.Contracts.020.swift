public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Envelope.Views {
    public struct Correct: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Views {
    public var correct: Docusign.Esignature.Path.Account.Envelope.Views.Correct { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}

extension Docusign.Esignature.Path.Account.Envelope.Views.Correct {
    public func create(
        returnUrl: String? = nil,
        settings: Docusign.Esignature.EnvelopeViewSettings? = nil,
        viewAccess: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeViews {
        try await self.contract.accounts.envelopes.views.correct.create(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Views.Correct.Request.Create(returnUrl: returnUrl, settings: settings, viewAccess: viewAccess)
        )
    }

    public func delete(beginOnTagger: String? = nil, returnUrl: String? = nil, suppressNavigation: String? = nil, viewUrl: String? = nil) async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.envelopes.views.correct.delete(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Views.Correct.Request.Delete(beginOnTagger: beginOnTagger, returnUrl: returnUrl, suppressNavigation: suppressNavigation, viewUrl: viewUrl)
        )
    }
}
