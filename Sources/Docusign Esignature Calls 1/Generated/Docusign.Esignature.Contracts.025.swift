public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.CurrentUser {
    public struct PasswordRules: Sendable {
        package let contract: DocusignEsignatureContracts.API
    }
}

extension Docusign.Esignature.Path.CurrentUser {
    public var passwordRules: Docusign.Esignature.Path.CurrentUser.PasswordRules { .init(contract: contract) }
}

extension Docusign.Esignature.Path.CurrentUser.PasswordRules {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserPasswordRules { try await self.contract.currentUser.passwordRules.get() }
}
