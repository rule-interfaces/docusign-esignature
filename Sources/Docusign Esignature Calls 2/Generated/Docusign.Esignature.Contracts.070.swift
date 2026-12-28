public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account.Template {
    public struct Lock: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let templateId: String
    }
}

extension Docusign.Esignature.Path.Account.Template {
    public var lock: Docusign.Esignature.Path.Account.Template.Lock { .init(contract: contract, accountId: accountId, templateId: templateId) }
}

extension Docusign.Esignature.Path.Account.Template.Lock {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.LockInformation {
        try await self.contract.accounts.templates.lock.get(accountId: self.accountId, templateId: self.templateId)
    }

    public func create(
        lockDurationInSeconds: String? = nil,
        lockedByApp: String? = nil,
        lockType: String? = nil,
        templatePassword: String? = nil,
        useScratchPad: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.LockInformation {
        try await self.contract.accounts.templates.lock.create(
            accountId: self.accountId,
            templateId: self.templateId,
            DocusignEsignatureContracts2.Accounts.Templates.Lock.Request.Create(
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
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.LockInformation {
        try await self.contract.accounts.templates.lock.update(
            accountId: self.accountId,
            templateId: self.templateId,
            DocusignEsignatureContracts2.Accounts.Templates.Lock.Request.Update(
                lockDurationInSeconds: lockDurationInSeconds,
                lockedByApp: lockedByApp,
                lockType: lockType,
                templatePassword: templatePassword,
                useScratchPad: useScratchPad
            )
        )
    }

    public func delete(
        lockDurationInSeconds: String? = nil,
        lockedByApp: String? = nil,
        lockType: String? = nil,
        templatePassword: String? = nil,
        useScratchPad: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.LockInformation {
        try await self.contract.accounts.templates.lock.delete(
            accountId: self.accountId,
            templateId: self.templateId,
            DocusignEsignatureContracts2.Accounts.Templates.Lock.Request.Delete(
                lockDurationInSeconds: lockDurationInSeconds,
                lockedByApp: lockedByApp,
                lockType: lockType,
                templatePassword: templatePassword,
                useScratchPad: useScratchPad
            )
        )
    }
}
