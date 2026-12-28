public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account.Envelope {
    public struct Lock: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope {
    public var lock: Docusign.Esignature.Path.Account.Envelope.Lock { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}

extension Docusign.Esignature.Path.Account.Envelope.Lock {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeLocks {
        try await self.contract.accounts.envelopes.lock.get(accountId: self.accountId, envelopeId: self.envelopeId)
    }

    public func create(
        lockDurationInSeconds: String? = nil,
        lockedByApp: String? = nil,
        lockType: String? = nil,
        templatePassword: String? = nil,
        useScratchPad: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeLocks {
        try await self.contract.accounts.envelopes.lock.create(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Lock.Request.Create(
                lockDurationInSeconds: lockDurationInSeconds,
                lockedByApp: lockedByApp,
                lockType: lockType,
                templatePassword: templatePassword,
                useScratchPad: useScratchPad
            )
        )
    }

    public func update(
        lockDurationInSeconds: String? = nil,
        lockedByApp: String? = nil,
        lockType: String? = nil,
        templatePassword: String? = nil,
        useScratchPad: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeLocks {
        try await self.contract.accounts.envelopes.lock.update(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Lock.Request.Update(
                lockDurationInSeconds: lockDurationInSeconds,
                lockedByApp: lockedByApp,
                lockType: lockType,
                templatePassword: templatePassword,
                useScratchPad: useScratchPad
            )
        )
    }

    public func delete() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeLocks {
        try await self.contract.accounts.envelopes.lock.delete(accountId: self.accountId, envelopeId: self.envelopeId)
    }
}
