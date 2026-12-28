import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientTokenClientURLs: Hashable, Sendable, JSON.Coded {
        @Named("onAccessCodeFailed")
        public var onAccessCodeFailed: String?
        @Named("onCancel")
        public var onCancel: String?
        @Named("onDecline")
        public var onDecline: String?
        @Named("onException")
        public var onException: String?
        @Named("onFaxPending")
        public var onFaxPending: String?
        @Named("onIdCheckFailed")
        public var onIdCheckFailed: String?
        @Named("onSessionTimeout")
        public var onSessionTimeout: String?
        @Named("onSigningComplete")
        public var onSigningComplete: String?
        @Named("onTTLExpired")
        public var onTtlExpired: String?
        @Named("onViewingComplete")
        public var onViewingComplete: String?

        public init(
            onAccessCodeFailed: String? = nil,
            onCancel: String? = nil,
            onDecline: String? = nil,
            onException: String? = nil,
            onFaxPending: String? = nil,
            onIdCheckFailed: String? = nil,
            onSessionTimeout: String? = nil,
            onSigningComplete: String? = nil,
            onTtlExpired: String? = nil,
            onViewingComplete: String? = nil
        ) {
            self.onAccessCodeFailed = onAccessCodeFailed
            self.onCancel = onCancel
            self.onDecline = onDecline
            self.onException = onException
            self.onFaxPending = onFaxPending
            self.onIdCheckFailed = onIdCheckFailed
            self.onSessionTimeout = onSessionTimeout
            self.onSigningComplete = onSigningComplete
            self.onTtlExpired = onTtlExpired
            self.onViewingComplete = onViewingComplete
        }
    }
}
