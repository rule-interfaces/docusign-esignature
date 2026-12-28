import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PowerForm: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String?
        @Named("createdDateTime")
        public var createdDateTime: String?
        @Named("emailBody")
        public var emailBody: String?
        @Named("emailSubject")
        public var emailSubject: String?
        public var envelopes: [Docusign.Esignature.Envelope]?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        public var instructions: String?
        @Named("isActive")
        public var isActive: String?
        @Named("lastUsed")
        public var lastUsed: String?
        @Named("limitUseInterval")
        public var limitUseInterval: String?
        @Named("limitUseIntervalEnabled")
        public var limitUseIntervalEnabled: String?
        @Named("limitUseIntervalUnits")
        public var limitUseIntervalUnits: String?
        @Named("maxUseEnabled")
        public var maxUseEnabled: String?
        public var name: String?
        @Named("powerFormId")
        public var powerFormId: String?
        @Named("powerFormUrl")
        public var powerFormUrl: String?
        public var recipients: [Docusign.Esignature.PowerFormRecipient]?
        @Named("senderName")
        public var senderName: String?
        @Named("senderUserId")
        public var senderUserId: String?
        @Named("signingMode")
        public var signingMode: String?
        @Named("templateId")
        public var templateId: String?
        @Named("templateName")
        public var templateName: String?
        @Named("timesUsed")
        public var timesUsed: String?
        public var uri: String?
        @Named("usesRemaining")
        public var usesRemaining: String?

        public init(
            createdBy: String? = nil,
            createdDateTime: String? = nil,
            emailBody: String? = nil,
            emailSubject: String? = nil,
            envelopes: [Docusign.Esignature.Envelope]? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            instructions: String? = nil,
            isActive: String? = nil,
            lastUsed: String? = nil,
            limitUseInterval: String? = nil,
            limitUseIntervalEnabled: String? = nil,
            limitUseIntervalUnits: String? = nil,
            maxUseEnabled: String? = nil,
            name: String? = nil,
            powerFormId: String? = nil,
            powerFormUrl: String? = nil,
            recipients: [Docusign.Esignature.PowerFormRecipient]? = nil,
            senderName: String? = nil,
            senderUserId: String? = nil,
            signingMode: String? = nil,
            templateId: String? = nil,
            templateName: String? = nil,
            timesUsed: String? = nil,
            uri: String? = nil,
            usesRemaining: String? = nil
        ) {
            self.createdBy = createdBy
            self.createdDateTime = createdDateTime
            self.emailBody = emailBody
            self.emailSubject = emailSubject
            self.envelopes = envelopes
            self.errorDetails = errorDetails
            self.instructions = instructions
            self.isActive = isActive
            self.lastUsed = lastUsed
            self.limitUseInterval = limitUseInterval
            self.limitUseIntervalEnabled = limitUseIntervalEnabled
            self.limitUseIntervalUnits = limitUseIntervalUnits
            self.maxUseEnabled = maxUseEnabled
            self.name = name
            self.powerFormId = powerFormId
            self.powerFormUrl = powerFormUrl
            self.recipients = recipients
            self.senderName = senderName
            self.senderUserId = senderUserId
            self.signingMode = signingMode
            self.templateId = templateId
            self.templateName = templateName
            self.timesUsed = timesUsed
            self.uri = uri
            self.usesRemaining = usesRemaining
        }
    }
}
