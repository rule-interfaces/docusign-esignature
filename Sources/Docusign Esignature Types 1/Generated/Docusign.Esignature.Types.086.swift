import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountPasswordQuestionsRequired: Hashable, Sendable, JSON.Coded {
        @Named("maximumQuestions")
        public var maximumQuestions: String?
        @Named("minimumQuestions")
        public var minimumQuestions: String?

        public init(maximumQuestions: String? = nil, minimumQuestions: String? = nil) {
            self.maximumQuestions = maximumQuestions
            self.minimumQuestions = minimumQuestions
        }
    }
}
