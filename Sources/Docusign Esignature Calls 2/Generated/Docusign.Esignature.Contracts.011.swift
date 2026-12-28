public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Envelope {
    public struct HtmlDefinitions: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope {
    public var htmlDefinitions: Docusign.Esignature.Path.Account.Envelope.HtmlDefinitions { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}

extension Docusign.Esignature.Path.Account.Envelope.HtmlDefinitions {
    public func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentHtmlDefinitionOriginals {
        try await self.contract.accounts.envelopes.htmlDefinitions.list(accountId: self.accountId, envelopeId: self.envelopeId)
    }
}
