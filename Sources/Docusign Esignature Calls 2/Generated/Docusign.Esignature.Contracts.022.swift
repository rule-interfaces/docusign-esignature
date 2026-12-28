public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Envelope.Views {
    public struct Recipient: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Views {
    public var recipient: Docusign.Esignature.Path.Account.Envelope.Views.Recipient { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}

extension Docusign.Esignature.Path.Account.Envelope.Views.Recipient {
    public func create(
        assertionId: String? = nil,
        authenticationInstant: String? = nil,
        authenticationMethod: String? = nil,
        clientUrls: Docusign.Esignature.RecipientTokenClientURLs? = nil,
        clientUserId: String? = nil,
        displayFormat: String? = nil,
        email: String? = nil,
        frameAncestors: [String]? = nil,
        messageOrigins: [String]? = nil,
        pingFrequency: String? = nil,
        pingUrl: String? = nil,
        recipientId: String? = nil,
        returnUrl: String? = nil,
        securityDomain: String? = nil,
        userId: String? = nil,
        userName: String? = nil,
        xFrameOptions: String? = nil,
        xFrameOptionsAllowFromUrl: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeViews {
        try await self.contract.accounts.envelopes.views.recipient.create(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Views.Recipient.Request.Create(
                assertionId: assertionId,
                authenticationInstant: authenticationInstant,
                authenticationMethod: authenticationMethod,
                clientUrls: clientUrls,
                clientUserId: clientUserId,
                displayFormat: displayFormat,
                email: email,
                frameAncestors: frameAncestors,
                messageOrigins: messageOrigins,
                pingFrequency: pingFrequency,
                pingUrl: pingUrl,
                recipientId: recipientId,
                returnUrl: returnUrl,
                securityDomain: securityDomain,
                userId: userId,
                userName: userName,
                xFrameOptions: xFrameOptions,
                xFrameOptionsAllowFromUrl: xFrameOptionsAllowFromUrl
            )
        )
    }
}
