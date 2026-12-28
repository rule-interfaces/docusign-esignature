import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Settings {
    public struct PasswordRules: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account.Settings {
    public var passwordRules: Docusign.Esignature.Path.Account.Settings.PasswordRules { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Settings.PasswordRules {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountPasswordRules { try await self.contract.accounts.settings.passwordRules.get(accountId: self.accountId) }

    public func update(
        expirePassword: String? = nil,
        expirePasswordDays: String? = nil,
        expirePasswordDaysMetadata: Docusign.Esignature.AccountPasswordExpirePasswordDays? = nil,
        lockoutDurationMinutes: String? = nil,
        lockoutDurationMinutesMetadata: Docusign.Esignature.AccountPasswordLockoutDurationMinutes? = nil,
        lockoutDurationType: String? = nil,
        lockoutDurationTypeMetadata: Docusign.Esignature.AccountPasswordLockoutDurationType? = nil,
        minimumPasswordAgeDays: String? = nil,
        minimumPasswordAgeDaysMetadata: Docusign.Esignature.AccountPasswordMinimumPasswordAgeDays? = nil,
        minimumPasswordLength: String? = nil,
        minimumPasswordLengthMetadata: Docusign.Esignature.AccountMinimumPasswordLength? = nil,
        passwordIncludeDigit: String? = nil,
        passwordIncludeDigitOrSpecialCharacter: String? = nil,
        passwordIncludeLowerCase: String? = nil,
        passwordIncludeSpecialCharacter: String? = nil,
        passwordIncludeUpperCase: String? = nil,
        passwordStrengthType: String? = nil,
        passwordStrengthTypeMetadata: Docusign.Esignature.AccountPasswordStrengthType? = nil,
        questionsRequired: String? = nil,
        questionsRequiredMetadata: Docusign.Esignature.AccountPasswordQuestionsRequired? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountPasswordRules {
        try await self.contract.accounts.settings.passwordRules.update(
            accountId: self.accountId,
            DocusignEsignatureContracts2.Accounts.Settings.PasswordRules.Request.Update(
                expirePassword: expirePassword,
                expirePasswordDays: expirePasswordDays,
                expirePasswordDaysMetadata: expirePasswordDaysMetadata,
                lockoutDurationMinutes: lockoutDurationMinutes,
                lockoutDurationMinutesMetadata: lockoutDurationMinutesMetadata,
                lockoutDurationType: lockoutDurationType,
                lockoutDurationTypeMetadata: lockoutDurationTypeMetadata,
                minimumPasswordAgeDays: minimumPasswordAgeDays,
                minimumPasswordAgeDaysMetadata: minimumPasswordAgeDaysMetadata,
                minimumPasswordLength: minimumPasswordLength,
                minimumPasswordLengthMetadata: minimumPasswordLengthMetadata,
                passwordIncludeDigit: passwordIncludeDigit,
                passwordIncludeDigitOrSpecialCharacter: passwordIncludeDigitOrSpecialCharacter,
                passwordIncludeLowerCase: passwordIncludeLowerCase,
                passwordIncludeSpecialCharacter: passwordIncludeSpecialCharacter,
                passwordIncludeUpperCase: passwordIncludeUpperCase,
                passwordStrengthType: passwordStrengthType,
                passwordStrengthTypeMetadata: passwordStrengthTypeMetadata,
                questionsRequired: questionsRequired,
                questionsRequiredMetadata: questionsRequiredMetadata
            )
        )
    }
}
