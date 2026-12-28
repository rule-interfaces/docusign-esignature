import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkSendEnvelopesInfo: Hashable, Sendable, JSON.Coded {
        @Named("authoritativeCopy")
        public var authoritativeCopy: String?
        public var completed: String?
        public var correct: String?
        public var created: String?
        public var declined: String?
        public var deleted: String?
        public var delivered: String?
        @Named("digitalSignaturesPending")
        public var digitalSignaturesPending: String?
        public var sent: String?
        public var signed: String?
        @Named("timedOut")
        public var timedOut: String?
        @Named("transferCompleted")
        public var transferCompleted: String?
        public var voided: String?

        public init(
            authoritativeCopy: String? = nil,
            completed: String? = nil,
            correct: String? = nil,
            created: String? = nil,
            declined: String? = nil,
            deleted: String? = nil,
            delivered: String? = nil,
            digitalSignaturesPending: String? = nil,
            sent: String? = nil,
            signed: String? = nil,
            timedOut: String? = nil,
            transferCompleted: String? = nil,
            voided: String? = nil
        ) {
            self.authoritativeCopy = authoritativeCopy
            self.completed = completed
            self.correct = correct
            self.created = created
            self.declined = declined
            self.deleted = deleted
            self.delivered = delivered
            self.digitalSignaturesPending = digitalSignaturesPending
            self.sent = sent
            self.signed = signed
            self.timedOut = timedOut
            self.transferCompleted = transferCompleted
            self.voided = voided
        }
    }
}
