import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TabGroup: Hashable, Sendable, JSON.Coded {
        @Named("agreementAttribute")
        public var agreementAttribute: String?
        @Named("agreementAttributeLocked")
        public var agreementAttributeLocked: String?
        @Named("anchorAllowWhiteSpaceInCharacters")
        public var anchorAllowWhiteSpaceInCharacters: String?
        @Named("anchorAllowWhiteSpaceInCharactersMetadata")
        public var anchorAllowWhiteSpaceInCharactersMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("anchorCaseSensitive")
        public var anchorCaseSensitive: String?
        @Named("anchorCaseSensitiveMetadata")
        public var anchorCaseSensitiveMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("anchorHorizontalAlignment")
        public var anchorHorizontalAlignment: String?
        @Named("anchorHorizontalAlignmentMetadata")
        public var anchorHorizontalAlignmentMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("anchorIgnoreIfNotPresent")
        public var anchorIgnoreIfNotPresent: String?
        @Named("anchorIgnoreIfNotPresentMetadata")
        public var anchorIgnoreIfNotPresentMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("anchorMatchWholeWord")
        public var anchorMatchWholeWord: String?
        @Named("anchorMatchWholeWordMetadata")
        public var anchorMatchWholeWordMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("anchorString")
        public var anchorString: String?
        @Named("anchorStringMetadata")
        public var anchorStringMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("anchorTabProcessorVersion")
        public var anchorTabProcessorVersion: String?
        @Named("anchorTabProcessorVersionMetadata")
        public var anchorTabProcessorVersionMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("anchorTabScope")
        public var anchorTabScope: String?
        @Named("anchorUnits")
        public var anchorUnits: String?
        @Named("anchorUnitsMetadata")
        public var anchorUnitsMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("anchorXOffset")
        public var anchorXOffset: String?
        @Named("anchorXOffsetMetadata")
        public var anchorXOffsetMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("anchorYOffset")
        public var anchorYOffset: String?
        @Named("anchorYOffsetMetadata")
        public var anchorYOffsetMetadata: Docusign.Esignature.PropertyMetadata?
        public var caption: String?
        @Named("captionMetadata")
        public var captionMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("conditionalParentLabel")
        public var conditionalParentLabel: String?
        @Named("conditionalParentLabelMetadata")
        public var conditionalParentLabelMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("conditionalParentValue")
        public var conditionalParentValue: String?
        @Named("conditionalParentValueMetadata")
        public var conditionalParentValueMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("connectedObjectDetails")
        public var connectedObjectDetails: Docusign.Esignature.ConnectedObjectDetails?
        @Named("customTabId")
        public var customTabId: String?
        @Named("customTabIdMetadata")
        public var customTabIdMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("documentId")
        public var documentId: String?
        @Named("documentIdMetadata")
        public var documentIdMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("extensionData")
        public var extensionData: Docusign.Esignature.ExtensionData?
        @Named("formOrder")
        public var formOrder: String?
        @Named("formOrderMetadata")
        public var formOrderMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("formPageLabel")
        public var formPageLabel: String?
        @Named("formPageLabelMetadata")
        public var formPageLabelMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("formPageNumber")
        public var formPageNumber: String?
        @Named("formPageNumberMetadata")
        public var formPageNumberMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("groupLabel")
        public var groupLabel: String?
        @Named("groupLabelMetadata")
        public var groupLabelMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("groupRule")
        public var groupRule: String?
        @Named("groupRuleMetadata")
        public var groupRuleMetadata: Docusign.Esignature.PropertyMetadata?
        public var height: String?
        @Named("heightMetadata")
        public var heightMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("maximumAllowed")
        public var maximumAllowed: String?
        @Named("maximumAllowedMetadata")
        public var maximumAllowedMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("mergeField")
        public var mergeField: Docusign.Esignature.MergeField?
        @Named("mergeFieldXml")
        public var mergeFieldXml: String?
        @Named("minimumRequired")
        public var minimumRequired: String?
        @Named("minimumRequiredMetadata")
        public var minimumRequiredMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("pageNumber")
        public var pageNumber: String?
        @Named("pageNumberMetadata")
        public var pageNumberMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("recipientId")
        public var recipientId: String?
        @Named("recipientIdGuid")
        public var recipientIdGuid: String?
        @Named("recipientIdGuidMetadata")
        public var recipientIdGuidMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("recipientIdMetadata")
        public var recipientIdMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("smartContractInformation")
        public var smartContractInformation: Docusign.Esignature.SmartContractInformation?
        public var source: String?
        public var status: String?
        @Named("statusMetadata")
        public var statusMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("tabFullyQualifiedPath")
        public var tabFullyQualifiedPath: String?
        @Named("tabGroupLabels")
        public var tabGroupLabels: [String]?
        @Named("tabGroupLabelsMetadata")
        public var tabGroupLabelsMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("tabId")
        public var tabId: String?
        @Named("tabIdMetadata")
        public var tabIdMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("tabOrder")
        public var tabOrder: String?
        @Named("tabOrderMetadata")
        public var tabOrderMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("tabScope")
        public var tabScope: String?
        @Named("tabScopeMetadata")
        public var tabScopeMetadata: Docusign.Esignature.PropertyMetadata?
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
        @Named("toolTipMetadata")
        public var toolTipMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("validationMessage")
        public var validationMessage: String?
        @Named("validationMessageMetadata")
        public var validationMessageMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("warningDetails")
        public var warningDetails: Docusign.Esignature.ErrorDetails?
        public var width: String?
        @Named("widthMetadata")
        public var widthMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("xPosition")
        public var xPosition: String?
        @Named("xPositionMetadata")
        public var xPositionMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("yPosition")
        public var yPosition: String?
        @Named("yPositionMetadata")
        public var yPositionMetadata: Docusign.Esignature.PropertyMetadata?

        @inline(never)
        public init(
            agreementAttribute: String? = nil,
            agreementAttributeLocked: String? = nil,
            anchorAllowWhiteSpaceInCharacters: String? = nil,
            anchorAllowWhiteSpaceInCharactersMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            anchorCaseSensitive: String? = nil,
            anchorCaseSensitiveMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            anchorHorizontalAlignment: String? = nil,
            anchorHorizontalAlignmentMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            anchorIgnoreIfNotPresent: String? = nil,
            anchorIgnoreIfNotPresentMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            anchorMatchWholeWord: String? = nil,
            anchorMatchWholeWordMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            anchorString: String? = nil,
            anchorStringMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            anchorTabProcessorVersion: String? = nil,
            anchorTabProcessorVersionMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            anchorTabScope: String? = nil,
            anchorUnits: String? = nil,
            anchorUnitsMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            anchorXOffset: String? = nil,
            anchorXOffsetMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            anchorYOffset: String? = nil,
            anchorYOffsetMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            caption: String? = nil,
            captionMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            conditionalParentLabel: String? = nil,
            conditionalParentLabelMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            conditionalParentValue: String? = nil,
            conditionalParentValueMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            connectedObjectDetails: Docusign.Esignature.ConnectedObjectDetails? = nil,
            customTabId: String? = nil,
            customTabIdMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            documentId: String? = nil,
            documentIdMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            extensionData: Docusign.Esignature.ExtensionData? = nil,
            formOrder: String? = nil,
            formOrderMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            formPageLabel: String? = nil,
            formPageLabelMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            formPageNumber: String? = nil,
            formPageNumberMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            groupLabel: String? = nil,
            groupLabelMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            groupRule: String? = nil,
            groupRuleMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            height: String? = nil,
            heightMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            maximumAllowed: String? = nil,
            maximumAllowedMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            mergeField: Docusign.Esignature.MergeField? = nil,
            mergeFieldXml: String? = nil,
            minimumRequired: String? = nil,
            minimumRequiredMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            pageNumber: String? = nil,
            pageNumberMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            recipientId: String? = nil,
            recipientIdGuid: String? = nil,
            recipientIdGuidMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            recipientIdMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            smartContractInformation: Docusign.Esignature.SmartContractInformation? = nil,
            source: String? = nil,
            status: String? = nil,
            statusMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            tabFullyQualifiedPath: String? = nil,
            tabGroupLabels: [String]? = nil,
            tabGroupLabelsMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            tabId: String? = nil,
            tabIdMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            tabOrder: String? = nil,
            tabOrderMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            tabScope: String? = nil,
            tabScopeMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            tabType: String? = nil,
            tabTypeMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            templateLocked: String? = nil,
            templateLockedMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            templateRequired: String? = nil,
            templateRequiredMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            tooltip: String? = nil,
            toolTipMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            validationMessage: String? = nil,
            validationMessageMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            warningDetails: Docusign.Esignature.ErrorDetails? = nil,
            width: String? = nil,
            widthMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            xPosition: String? = nil,
            xPositionMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            yPosition: String? = nil,
            yPositionMetadata: Docusign.Esignature.PropertyMetadata? = nil
        ) {
            self.agreementAttribute = agreementAttribute
            self.agreementAttributeLocked = agreementAttributeLocked
            self.anchorAllowWhiteSpaceInCharacters = anchorAllowWhiteSpaceInCharacters
            self.anchorAllowWhiteSpaceInCharactersMetadata = anchorAllowWhiteSpaceInCharactersMetadata
            self.anchorCaseSensitive = anchorCaseSensitive
            self.anchorCaseSensitiveMetadata = anchorCaseSensitiveMetadata
            self.anchorHorizontalAlignment = anchorHorizontalAlignment
            self.anchorHorizontalAlignmentMetadata = anchorHorizontalAlignmentMetadata
            self.anchorIgnoreIfNotPresent = anchorIgnoreIfNotPresent
            self.anchorIgnoreIfNotPresentMetadata = anchorIgnoreIfNotPresentMetadata
            self.anchorMatchWholeWord = anchorMatchWholeWord
            self.anchorMatchWholeWordMetadata = anchorMatchWholeWordMetadata
            self.anchorString = anchorString
            self.anchorStringMetadata = anchorStringMetadata
            self.anchorTabProcessorVersion = anchorTabProcessorVersion
            self.anchorTabProcessorVersionMetadata = anchorTabProcessorVersionMetadata
            self.anchorTabScope = anchorTabScope
            self.anchorUnits = anchorUnits
            self.anchorUnitsMetadata = anchorUnitsMetadata
            self.anchorXOffset = anchorXOffset
            self.anchorXOffsetMetadata = anchorXOffsetMetadata
            self.anchorYOffset = anchorYOffset
            self.anchorYOffsetMetadata = anchorYOffsetMetadata
            self.caption = caption
            self.captionMetadata = captionMetadata
            self.conditionalParentLabel = conditionalParentLabel
            self.conditionalParentLabelMetadata = conditionalParentLabelMetadata
            self.conditionalParentValue = conditionalParentValue
            self.conditionalParentValueMetadata = conditionalParentValueMetadata
            self.connectedObjectDetails = connectedObjectDetails
            self.customTabId = customTabId
            self.customTabIdMetadata = customTabIdMetadata
            self.documentId = documentId
            self.documentIdMetadata = documentIdMetadata
            self.errorDetails = errorDetails
            self.extensionData = extensionData
            self.formOrder = formOrder
            self.formOrderMetadata = formOrderMetadata
            self.formPageLabel = formPageLabel
            self.formPageLabelMetadata = formPageLabelMetadata
            self.formPageNumber = formPageNumber
            self.formPageNumberMetadata = formPageNumberMetadata
            self.groupLabel = groupLabel
            self.groupLabelMetadata = groupLabelMetadata
            self.groupRule = groupRule
            self.groupRuleMetadata = groupRuleMetadata
            self.height = height
            self.heightMetadata = heightMetadata
            self.maximumAllowed = maximumAllowed
            self.maximumAllowedMetadata = maximumAllowedMetadata
            self.mergeField = mergeField
            self.mergeFieldXml = mergeFieldXml
            self.minimumRequired = minimumRequired
            self.minimumRequiredMetadata = minimumRequiredMetadata
            self.pageNumber = pageNumber
            self.pageNumberMetadata = pageNumberMetadata
            self.recipientId = recipientId
            self.recipientIdGuid = recipientIdGuid
            self.recipientIdGuidMetadata = recipientIdGuidMetadata
            self.recipientIdMetadata = recipientIdMetadata
            self.smartContractInformation = smartContractInformation
            self.source = source
            self.status = status
            self.statusMetadata = statusMetadata
            self.tabFullyQualifiedPath = tabFullyQualifiedPath
            self.tabGroupLabels = tabGroupLabels
            self.tabGroupLabelsMetadata = tabGroupLabelsMetadata
            self.tabId = tabId
            self.tabIdMetadata = tabIdMetadata
            self.tabOrder = tabOrder
            self.tabOrderMetadata = tabOrderMetadata
            self.tabScope = tabScope
            self.tabScopeMetadata = tabScopeMetadata
            self.tabType = tabType
            self.tabTypeMetadata = tabTypeMetadata
            self.templateLocked = templateLocked
            self.templateLockedMetadata = templateLockedMetadata
            self.templateRequired = templateRequired
            self.templateRequiredMetadata = templateRequiredMetadata
            self.tooltip = tooltip
            self.toolTipMetadata = toolTipMetadata
            self.validationMessage = validationMessage
            self.validationMessageMetadata = validationMessageMetadata
            self.warningDetails = warningDetails
            self.width = width
            self.widthMetadata = widthMetadata
            self.xPosition = xPosition
            self.xPositionMetadata = xPositionMetadata
            self.yPosition = yPosition
            self.yPositionMetadata = yPositionMetadata
        }
    }
}
