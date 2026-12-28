import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadioGroup: Hashable, Sendable, JSON.Coded {
        @Named("conditionalParentLabel")
        public var conditionalParentLabel: String?
        @Named("conditionalParentLabelMetadata")
        public var conditionalParentLabelMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("conditionalParentValue")
        public var conditionalParentValue: String?
        @Named("conditionalParentValueMetadata")
        public var conditionalParentValueMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("documentId")
        public var documentId: String?
        @Named("documentIdMetadata")
        public var documentIdMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("groupName")
        public var groupName: String?
        @Named("groupNameMetadata")
        public var groupNameMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("originalValue")
        public var originalValue: String?
        @Named("originalValueMetadata")
        public var originalValueMetadata: Docusign.Esignature.PropertyMetadata?
        public var radios: [Docusign.Esignature.Radio]?
        @Named("recipientId")
        public var recipientId: String?
        @Named("recipientIdGuid")
        public var recipientIdGuid: String?
        @Named("recipientIdGuidMetadata")
        public var recipientIdGuidMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("recipientIdMetadata")
        public var recipientIdMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("requireAll")
        public var requireAll: String?
        @Named("requireAllMetadata")
        public var requireAllMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("requireInitialOnSharedChange")
        public var requireInitialOnSharedChange: String?
        @Named("requireInitialOnSharedChangeMetadata")
        public var requireInitialOnSharedChangeMetadata: Docusign.Esignature.PropertyMetadata?
        public var shared: String?
        @Named("sharedMetadata")
        public var sharedMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("shareToRecipients")
        public var shareToRecipients: String?
        @Named("shareToRecipientsMetadata")
        public var shareToRecipientsMetadata: Docusign.Esignature.PropertyMetadata?
        public var source: String?
        @Named("tabType")
        public var tabType: String?
        @Named("tabTypeMetadata")
        public var tabTypeMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("templateLocked")
        public var templateLocked: String?
        @Named("templateLockedMetadata")
        public var templateLockedMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("templateRequired")
        public var templateRequired: String?
        @Named("templateRequiredMetadata")
        public var templateRequiredMetadata: Docusign.Esignature.PropertyMetadata?
        public var tooltip: String?
        @Named("tooltipMetadata")
        public var tooltipMetadata: Docusign.Esignature.PropertyMetadata?
        public var value: String?
        @Named("valueMetadata")
        public var valueMetadata: Docusign.Esignature.PropertyMetadata?

        @inline(never)
        public init(
            conditionalParentLabel: String? = nil,
            conditionalParentLabelMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            conditionalParentValue: String? = nil,
            conditionalParentValueMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            documentId: String? = nil,
            documentIdMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            groupName: String? = nil,
            groupNameMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            originalValue: String? = nil,
            originalValueMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            radios: [Docusign.Esignature.Radio]? = nil,
            recipientId: String? = nil,
            recipientIdGuid: String? = nil,
            recipientIdGuidMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            recipientIdMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            requireAll: String? = nil,
            requireAllMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            requireInitialOnSharedChange: String? = nil,
            requireInitialOnSharedChangeMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            shared: String? = nil,
            sharedMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            shareToRecipients: String? = nil,
            shareToRecipientsMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            source: String? = nil,
            tabType: String? = nil,
            tabTypeMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            templateLocked: String? = nil,
            templateLockedMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            templateRequired: String? = nil,
            templateRequiredMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            tooltip: String? = nil,
            tooltipMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            value: String? = nil,
            valueMetadata: Docusign.Esignature.PropertyMetadata? = nil
        ) {
            self.conditionalParentLabel = conditionalParentLabel
            self.conditionalParentLabelMetadata = conditionalParentLabelMetadata
            self.conditionalParentValue = conditionalParentValue
            self.conditionalParentValueMetadata = conditionalParentValueMetadata
            self.documentId = documentId
            self.documentIdMetadata = documentIdMetadata
            self.groupName = groupName
            self.groupNameMetadata = groupNameMetadata
            self.originalValue = originalValue
            self.originalValueMetadata = originalValueMetadata
            self.radios = radios
            self.recipientId = recipientId
            self.recipientIdGuid = recipientIdGuid
            self.recipientIdGuidMetadata = recipientIdGuidMetadata
            self.recipientIdMetadata = recipientIdMetadata
            self.requireAll = requireAll
            self.requireAllMetadata = requireAllMetadata
            self.requireInitialOnSharedChange = requireInitialOnSharedChange
            self.requireInitialOnSharedChangeMetadata = requireInitialOnSharedChangeMetadata
            self.shared = shared
            self.sharedMetadata = sharedMetadata
            self.shareToRecipients = shareToRecipients
            self.shareToRecipientsMetadata = shareToRecipientsMetadata
            self.source = source
            self.tabType = tabType
            self.tabTypeMetadata = tabTypeMetadata
            self.templateLocked = templateLocked
            self.templateLockedMetadata = templateLockedMetadata
            self.templateRequired = templateRequired
            self.templateRequiredMetadata = templateRequiredMetadata
            self.tooltip = tooltip
            self.tooltipMetadata = tooltipMetadata
            self.value = value
            self.valueMetadata = valueMetadata
        }
    }
}
