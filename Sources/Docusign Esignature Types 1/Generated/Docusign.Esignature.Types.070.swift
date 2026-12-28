import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DelayedRouting: Hashable, Sendable, JSON.Coded {
        @Named("resumeDate")
        public var resumeDate: String?
        public var rules: [Docusign.Esignature.EnvelopeDelayRule]?
        public var status: String?

        public init(resumeDate: String? = nil, rules: [Docusign.Esignature.EnvelopeDelayRule]? = nil, status: String? = nil) {
            self.resumeDate = resumeDate
            self.rules = rules
            self.status = status
        }
    }
}
