import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopePurgeConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("purgeEnvelopes")
        public var purgeEnvelopes: String?
        @Named("redactPII")
        public var redactPii: String?
        @Named("removeTabsAndEnvelopeAttachments")
        public var removeTabsAndEnvelopeAttachments: String?
        @Named("retentionDays")
        public var retentionDays: String?

        public init(purgeEnvelopes: String? = nil, redactPii: String? = nil, removeTabsAndEnvelopeAttachments: String? = nil, retentionDays: String? = nil) {
            self.purgeEnvelopes = purgeEnvelopes
            self.redactPii = redactPii
            self.removeTabsAndEnvelopeAttachments = removeTabsAndEnvelopeAttachments
            self.retentionDays = retentionDays
        }
    }
}
