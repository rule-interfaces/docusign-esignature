public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Envelope {
    public struct AuditEvents: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope {
    public var auditEvents: Docusign.Esignature.Path.Account.Envelope.AuditEvents { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}

extension Docusign.Esignature.Path.Account.Envelope.AuditEvents {
    public func list(locale: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeAuditEventResponse {
        try await self.contract.accounts.envelopes.auditEvents.list(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.AuditEvents.Request.ListQuery(locale: locale)
        )
    }
}
