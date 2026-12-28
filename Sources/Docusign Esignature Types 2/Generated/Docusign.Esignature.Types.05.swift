import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectLog: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("configUrl")
        public var configUrl: String?
        @Named("connectDebugLog")
        public var connectDebugLog: [Docusign.Esignature.ConnectDebugLog]?
        @Named("connectId")
        public var connectId: String?
        public var created: String?
        public var email: String?
        @Named("envelopeId")
        public var envelopeId: String?
        public var error: String?
        @Named("failureId")
        public var failureId: String?
        @Named("failureUri")
        public var failureUri: String?
        @Named("lastTry")
        public var lastTry: String?
        @Named("logId")
        public var logId: String?
        @Named("logUri")
        public var logUri: String?
        @Named("retryCount")
        public var retryCount: String?
        @Named("retryUri")
        public var retryUri: String?
        public var status: String?
        public var subject: String?
        @Named("userName")
        public var userName: String?

        public init(
            accountId: String? = nil,
            configUrl: String? = nil,
            connectDebugLog: [Docusign.Esignature.ConnectDebugLog]? = nil,
            connectId: String? = nil,
            created: String? = nil,
            email: String? = nil,
            envelopeId: String? = nil,
            error: String? = nil,
            failureId: String? = nil,
            failureUri: String? = nil,
            lastTry: String? = nil,
            logId: String? = nil,
            logUri: String? = nil,
            retryCount: String? = nil,
            retryUri: String? = nil,
            status: String? = nil,
            subject: String? = nil,
            userName: String? = nil
        ) {
            self.accountId = accountId
            self.configUrl = configUrl
            self.connectDebugLog = connectDebugLog
            self.connectId = connectId
            self.created = created
            self.email = email
            self.envelopeId = envelopeId
            self.error = error
            self.failureId = failureId
            self.failureUri = failureUri
            self.lastTry = lastTry
            self.logId = logId
            self.logUri = logUri
            self.retryCount = retryCount
            self.retryUri = retryUri
            self.status = status
            self.subject = subject
            self.userName = userName
        }
    }
}
