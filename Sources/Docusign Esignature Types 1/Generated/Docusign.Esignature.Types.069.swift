import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopeDelayRule: Hashable, Sendable, JSON.Coded {
        public var delay: String?
        @Named("resumeDate")
        public var resumeDate: String?

        public init(delay: String? = nil, resumeDate: String? = nil) {
            self.delay = delay
            self.resumeDate = resumeDate
        }
    }
}
