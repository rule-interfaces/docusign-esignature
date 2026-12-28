public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Envelope {
    public struct TabsBlob: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope {
    public var tabsBlob: Docusign.Esignature.Path.Account.Envelope.TabsBlob { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}

extension Docusign.Esignature.Path.Account.Envelope.TabsBlob {
    public func get() async throws(Docusign.Esignature.Failure) { try await self.contract.accounts.envelopes.tabsBlob.get(accountId: self.accountId, envelopeId: self.envelopeId) }

    public func update() async throws(Docusign.Esignature.Failure) { try await self.contract.accounts.envelopes.tabsBlob.update(accountId: self.accountId, envelopeId: self.envelopeId) }
}
