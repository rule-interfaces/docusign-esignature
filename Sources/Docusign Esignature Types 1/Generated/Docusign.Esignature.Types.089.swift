import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountNotification: Hashable, Sendable, JSON.Coded {
        public var expirations: Docusign.Esignature.Expirations?
        public var reminders: Docusign.Esignature.Reminders?
        @Named("userOverrideEnabled")
        public var userOverrideEnabled: String?

        public init(expirations: Docusign.Esignature.Expirations? = nil, reminders: Docusign.Esignature.Reminders? = nil, userOverrideEnabled: String? = nil) {
            self.expirations = expirations
            self.reminders = reminders
            self.userOverrideEnabled = userOverrideEnabled
        }
    }
}
