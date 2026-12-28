import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForgottenPasswordInformation: Hashable, Sendable, JSON.Coded {
        @Named("forgottenPasswordAnswer1")
        public var forgottenPasswordAnswer1: String?
        @Named("forgottenPasswordAnswer2")
        public var forgottenPasswordAnswer2: String?
        @Named("forgottenPasswordAnswer3")
        public var forgottenPasswordAnswer3: String?
        @Named("forgottenPasswordAnswer4")
        public var forgottenPasswordAnswer4: String?
        @Named("forgottenPasswordQuestion1")
        public var forgottenPasswordQuestion1: String?
        @Named("forgottenPasswordQuestion2")
        public var forgottenPasswordQuestion2: String?
        @Named("forgottenPasswordQuestion3")
        public var forgottenPasswordQuestion3: String?
        @Named("forgottenPasswordQuestion4")
        public var forgottenPasswordQuestion4: String?

        public init(
            forgottenPasswordAnswer1: String? = nil,
            forgottenPasswordAnswer2: String? = nil,
            forgottenPasswordAnswer3: String? = nil,
            forgottenPasswordAnswer4: String? = nil,
            forgottenPasswordQuestion1: String? = nil,
            forgottenPasswordQuestion2: String? = nil,
            forgottenPasswordQuestion3: String? = nil,
            forgottenPasswordQuestion4: String? = nil
        ) {
            self.forgottenPasswordAnswer1 = forgottenPasswordAnswer1
            self.forgottenPasswordAnswer2 = forgottenPasswordAnswer2
            self.forgottenPasswordAnswer3 = forgottenPasswordAnswer3
            self.forgottenPasswordAnswer4 = forgottenPasswordAnswer4
            self.forgottenPasswordQuestion1 = forgottenPasswordQuestion1
            self.forgottenPasswordQuestion2 = forgottenPasswordQuestion2
            self.forgottenPasswordQuestion3 = forgottenPasswordQuestion3
            self.forgottenPasswordQuestion4 = forgottenPasswordQuestion4
        }
    }
}
