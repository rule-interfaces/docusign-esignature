import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduledSending: Hashable, Sendable, JSON.Coded {
        @Named("bulkListId")
        public var bulkListId: String?
        @Named("resumeDate")
        public var resumeDate: String?
        public var rules: [Docusign.Esignature.EnvelopeDelayRule]?
        public var status: String?

        public init(bulkListId: String? = nil, resumeDate: String? = nil, rules: [Docusign.Esignature.EnvelopeDelayRule]? = nil, status: String? = nil) {
            self.bulkListId = bulkListId
            self.resumeDate = resumeDate
            self.rules = rules
            self.status = status
        }
    }
}
