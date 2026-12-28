import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminMessage: Hashable, Sendable, JSON.Coded {
        @Named("baseMessage")
        public var baseMessage: String?
        @Named("moreInformation")
        public var moreInformation: String?

        public init(baseMessage: String? = nil, moreInformation: String? = nil) {
            self.baseMessage = baseMessage
            self.moreInformation = moreInformation
        }
    }
}
