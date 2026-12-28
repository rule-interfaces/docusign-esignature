public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Envelope.Views {
    public struct RecipientPreview: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Views {
    public var recipientPreview: Docusign.Esignature.Path.Account.Envelope.Views.RecipientPreview { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}

extension Docusign.Esignature.Path.Account.Envelope.Views.RecipientPreview {
    public func create(
        assertionId: String? = nil,
        authenticationInstant: String? = nil,
        authenticationMethod: String? = nil,
        clientUrls: Docusign.Esignature.RecipientTokenClientURLs? = nil,
        pingFrequency: String? = nil,
        pingUrl: String? = nil,
        recipientId: String? = nil,
        returnUrl: String? = nil,
        securityDomain: String? = nil,
        xFrameOptions: String? = nil,
        xFrameOptionsAllowFromUrl: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ViewUrl {
        try await self.contract.accounts.envelopes.views.recipientPreview.create(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Views.RecipientPreview.Request.Create(
                assertionId: assertionId,
                authenticationInstant: authenticationInstant,
                authenticationMethod: authenticationMethod,
                clientUrls: clientUrls,
                pingFrequency: pingFrequency,
                pingUrl: pingUrl,
                recipientId: recipientId,
                returnUrl: returnUrl,
                securityDomain: securityDomain,
                xFrameOptions: xFrameOptions,
                xFrameOptionsAllowFromUrl: xFrameOptionsAllowFromUrl
            )
        )
    }
}
