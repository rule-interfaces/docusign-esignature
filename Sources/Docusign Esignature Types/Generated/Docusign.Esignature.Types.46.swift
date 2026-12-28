import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopeTransferRule: Hashable, Sendable, JSON.Coded {
        @Named("carbonCopyOriginalOwner")
        public var carbonCopyOriginalOwner: String?
        public var enabled: String?
        @Named("envelopeTransferRuleId")
        public var envelopeTransferRuleId: String?
        @Named("eventType")
        public var eventType: String?
        @Named("fromGroup")
        public var fromGroup: Docusign.Esignature.Group?
        @Named("fromUser")
        public var fromUser: Docusign.Esignature.UserInformation?
        @Named("modifiedDate")
        public var modifiedDate: String?
        @Named("modifiedUser")
        public var modifiedUser: Docusign.Esignature.UserInformation?
        @Named("toFolder")
        public var toFolder: Docusign.Esignature.Folder?
        @Named("toUser")
        public var toUser: Docusign.Esignature.UserInformation?

        @inline(never)
        public init(
            carbonCopyOriginalOwner: String? = nil,
            enabled: String? = nil,
            envelopeTransferRuleId: String? = nil,
            eventType: String? = nil,
            fromGroup: Docusign.Esignature.Group? = nil,
            fromUser: Docusign.Esignature.UserInformation? = nil,
            modifiedDate: String? = nil,
            modifiedUser: Docusign.Esignature.UserInformation? = nil,
            toFolder: Docusign.Esignature.Folder? = nil,
            toUser: Docusign.Esignature.UserInformation? = nil
        ) {
            self.carbonCopyOriginalOwner = carbonCopyOriginalOwner
            self.enabled = enabled
            self.envelopeTransferRuleId = envelopeTransferRuleId
            self.eventType = eventType
            self.fromGroup = fromGroup
            self.fromUser = fromUser
            self.modifiedDate = modifiedDate
            self.modifiedUser = modifiedUser
            self.toFolder = toFolder
            self.toUser = toUser
        }
    }
}
