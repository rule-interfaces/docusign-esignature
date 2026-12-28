import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountPasswordStrengthTypeOption: Hashable, Sendable, JSON.Coded {
        @Named("minimumLength")
        public var minimumLength: String?
        public var name: String?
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

        public init(
            minimumLength: String? = nil,
            name: String? = nil,
            passwordIncludeDigit: String? = nil,
            passwordIncludeDigitOrSpecialCharacter: String? = nil,
            passwordIncludeLowerCase: String? = nil,
            passwordIncludeSpecialCharacter: String? = nil,
            passwordIncludeUpperCase: String? = nil
        ) {
            self.minimumLength = minimumLength
            self.name = name
            self.passwordIncludeDigit = passwordIncludeDigit
            self.passwordIncludeDigitOrSpecialCharacter = passwordIncludeDigitOrSpecialCharacter
            self.passwordIncludeLowerCase = passwordIncludeLowerCase
            self.passwordIncludeSpecialCharacter = passwordIncludeSpecialCharacter
            self.passwordIncludeUpperCase = passwordIncludeUpperCase
        }
    }
}
