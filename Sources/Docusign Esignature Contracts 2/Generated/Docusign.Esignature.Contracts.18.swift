import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts2.Accounts.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PasswordRules: PasswordRules.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountPasswordRules
            func update(
                accountId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Settings.PasswordRules.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountPasswordRules
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings.PasswordRules: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Settings.PasswordRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "settings/password_rules"
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings.PasswordRules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "settings/password_rules"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Settings.PasswordRules.Request.Update.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Settings.PasswordRules {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Settings.PasswordRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("expirePassword")
        public var expirePassword: String?
        @Named("expirePasswordDays")
        public var expirePasswordDays: String?
        @Named("expirePasswordDaysMetadata")
        public var expirePasswordDaysMetadata: Docusign.Esignature.AccountPasswordExpirePasswordDays?
        @Named("lockoutDurationMinutes")
        public var lockoutDurationMinutes: String?
        @Named("lockoutDurationMinutesMetadata")
        public var lockoutDurationMinutesMetadata: Docusign.Esignature.AccountPasswordLockoutDurationMinutes?
        @Named("lockoutDurationType")
        public var lockoutDurationType: String?
        @Named("lockoutDurationTypeMetadata")
        public var lockoutDurationTypeMetadata: Docusign.Esignature.AccountPasswordLockoutDurationType?
        @Named("minimumPasswordAgeDays")
        public var minimumPasswordAgeDays: String?
        @Named("minimumPasswordAgeDaysMetadata")
        public var minimumPasswordAgeDaysMetadata: Docusign.Esignature.AccountPasswordMinimumPasswordAgeDays?
        @Named("minimumPasswordLength")
        public var minimumPasswordLength: String?
        @Named("minimumPasswordLengthMetadata")
        public var minimumPasswordLengthMetadata: Docusign.Esignature.AccountMinimumPasswordLength?
        @Named("passwordIncludeDigit")
        public var passwordIncludeDigit: String?
        @Named("passwordIncludeDigitOrSpecialCharacter")
        public var passwordIncludeDigitOrSpecialCharacter: String?
        @Named("passwordIncludeLowerCase")
        public var passwordIncludeLowerCase: String?
        @Named("passwordIncludeSpecialCharacter")
        public var passwordIncludeSpecialCharacter: String?
        @Named("passwordIncludeUpperCase")
        public var passwordIncludeUpperCase: String?
        @Named("passwordStrengthType")
        public var passwordStrengthType: String?
        @Named("passwordStrengthTypeMetadata")
        public var passwordStrengthTypeMetadata: Docusign.Esignature.AccountPasswordStrengthType?
        @Named("questionsRequired")
        public var questionsRequired: String?
        @Named("questionsRequiredMetadata")
        public var questionsRequiredMetadata: Docusign.Esignature.AccountPasswordQuestionsRequired?

        public init(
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
        ) {
            self.expirePassword = expirePassword
            self.expirePasswordDays = expirePasswordDays
            self.expirePasswordDaysMetadata = expirePasswordDaysMetadata
            self.lockoutDurationMinutes = lockoutDurationMinutes
            self.lockoutDurationMinutesMetadata = lockoutDurationMinutesMetadata
            self.lockoutDurationType = lockoutDurationType
            self.lockoutDurationTypeMetadata = lockoutDurationTypeMetadata
            self.minimumPasswordAgeDays = minimumPasswordAgeDays
            self.minimumPasswordAgeDaysMetadata = minimumPasswordAgeDaysMetadata
            self.minimumPasswordLength = minimumPasswordLength
            self.minimumPasswordLengthMetadata = minimumPasswordLengthMetadata
            self.passwordIncludeDigit = passwordIncludeDigit
            self.passwordIncludeDigitOrSpecialCharacter = passwordIncludeDigitOrSpecialCharacter
            self.passwordIncludeLowerCase = passwordIncludeLowerCase
            self.passwordIncludeSpecialCharacter = passwordIncludeSpecialCharacter
            self.passwordIncludeUpperCase = passwordIncludeUpperCase
            self.passwordStrengthType = passwordStrengthType
            self.passwordStrengthTypeMetadata = passwordStrengthTypeMetadata
            self.questionsRequired = questionsRequired
            self.questionsRequiredMetadata = questionsRequiredMetadata
        }
    }
}
