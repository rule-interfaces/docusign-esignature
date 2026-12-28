import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopesShareResponse: Hashable, Sendable, JSON.Coded {
        @Named("agentUser")
        public var agentUser: Docusign.Esignature.AuthorizationUser?
        @Named("createdTimestamp")
        public var createdTimestamp: String?
        @Named("envelopeId")
        public var envelopeId: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("modifiedTimestamp")
        public var modifiedTimestamp: String?
        public var permission: String?
        @Named("senderInfo")
        public var senderInfo: Docusign.Esignature.AuthorizationUser?
        @Named("shareId")
        public var shareId: String?
        public var subject: String?

        public init(
            agentUser: Docusign.Esignature.AuthorizationUser? = nil,
            createdTimestamp: String? = nil,
            envelopeId: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            modifiedTimestamp: String? = nil,
            permission: String? = nil,
            senderInfo: Docusign.Esignature.AuthorizationUser? = nil,
            shareId: String? = nil,
            subject: String? = nil
        ) {
            self.agentUser = agentUser
            self.createdTimestamp = createdTimestamp
            self.envelopeId = envelopeId
            self.errorDetails = errorDetails
            self.modifiedTimestamp = modifiedTimestamp
            self.permission = permission
            self.senderInfo = senderInfo
            self.shareId = shareId
            self.subject = subject
        }
    }
}
