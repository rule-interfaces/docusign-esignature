public import Byte
public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Envelope.Comments {
    public struct Transcript: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Comments {
    public var transcript: Docusign.Esignature.Path.Account.Envelope.Comments.Transcript { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}

extension Docusign.Esignature.Path.Account.Envelope.Comments.Transcript {
    public func get(encoding: String? = nil) async throws(Docusign.Esignature.Failure) -> [Byte] {
        try await self.contract.accounts.envelopes.comments.transcript.get(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Comments.Transcript.Request.GetQuery(encoding: encoding)
        )
    }
}
