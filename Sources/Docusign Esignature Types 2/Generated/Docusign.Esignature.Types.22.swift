import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormulaTab: Hashable, Sendable, JSON.Coded {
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
        public var bold: String?
        @Named("boldMetadata")
        public var boldMetadata: Docusign.Esignature.PropertyMetadata?
        public var caption: String?
        @Named("captionMetadata")
        public var captionMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("concealValueOnDocument")
        public var concealValueOnDocument: String?
        @Named("concealValueOnDocumentMetadata")
        public var concealValueOnDocumentMetadata: Docusign.Esignature.PropertyMetadata?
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
        @Named("disableAutoSize")
        public var disableAutoSize: String?
        @Named("disableAutoSizeMetadata")
        public var disableAutoSizeMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("documentId")
        public var documentId: String?
        @Named("documentIdMetadata")
        public var documentIdMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("extensionData")
        public var extensionData: Docusign.Esignature.ExtensionData?
        public var font: String?
        @Named("fontColor")
        public var fontColor: String?
        @Named("fontColorMetadata")
        public var fontColorMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("fontMetadata")
        public var fontMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("fontSize")
        public var fontSize: String?
        @Named("fontSizeMetadata")
        public var fontSizeMetadata: Docusign.Esignature.PropertyMetadata?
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
        public var formula: String?
        @Named("formulaMetadata")
        public var formulaMetadata: Docusign.Esignature.PropertyMetadata?
        public var height: String?
        @Named("heightMetadata")
        public var heightMetadata: Docusign.Esignature.PropertyMetadata?
        public var hidden: String?
        @Named("hiddenMetadata")
        public var hiddenMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("isPaymentAmountMetadata")
        public var isPaymentAmountMetadata: Docusign.Esignature.PropertyMetadata?
        public var italic: String?
        @Named("italicMetadata")
        public var italicMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("localePolicy")
        public var localePolicy: Docusign.Esignature.LocalePolicyTab?
        public var locked: String?
        @Named("lockedMetadata")
        public var lockedMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("maxLength")
        public var maxLength: String?
        @Named("maxLengthMetadata")
        public var maxLengthMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("mergeField")
        public var mergeField: Docusign.Esignature.MergeField?
        @Named("mergeFieldXml")
        public var mergeFieldXml: String?
        public var name: String?
        @Named("nameMetadata")
        public var nameMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("originalValue")
        public var originalValue: String?
        @Named("originalValueMetadata")
        public var originalValueMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("pageNumber")
        public var pageNumber: String?
        @Named("pageNumberMetadata")
        public var pageNumberMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("paymentDetails")
        public var paymentDetails: Docusign.Esignature.PaymentDetails?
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
        public var required: String?
        @Named("requiredMetadata")
        public var requiredMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("requireInitialOnSharedChange")
        public var requireInitialOnSharedChange: String?
        @Named("requireInitialOnSharedChangeMetadata")
        public var requireInitialOnSharedChangeMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("roundDecimalPlaces")
        public var roundDecimalPlaces: String?
        @Named("roundDecimalPlacesMetadata")
        public var roundDecimalPlacesMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("senderRequired")
        public var senderRequired: String?
        @Named("senderRequiredMetadata")
        public var senderRequiredMetadata: Docusign.Esignature.PropertyMetadata?
        public var shared: String?
        @Named("sharedMetadata")
        public var sharedMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("shareToRecipients")
        public var shareToRecipients: String?
        @Named("shareToRecipientsMetadata")
        public var shareToRecipientsMetadata: Docusign.Esignature.PropertyMetadata?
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
        @Named("tabLabel")
        public var tabLabel: String?
        @Named("tabLabelMetadata")
        public var tabLabelMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("tabOrder")
        public var tabOrder: String?
        @Named("tabOrderMetadata")
        public var tabOrderMetadata: Docusign.Esignature.PropertyMetadata?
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
        public var underline: String?
        @Named("underlineMetadata")
        public var underlineMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("validationMessage")
        public var validationMessage: String?
        @Named("validationMessageMetadata")
        public var validationMessageMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("validationPattern")
        public var validationPattern: String?
        @Named("validationPatternMetadata")
        public var validationPatternMetadata: Docusign.Esignature.PropertyMetadata?
        public var value: String?
        @Named("valueMetadata")
        public var valueMetadata: Docusign.Esignature.PropertyMetadata?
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
            bold: String? = nil,
            boldMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            caption: String? = nil,
            captionMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            concealValueOnDocument: String? = nil,
            concealValueOnDocumentMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            conditionalParentLabel: String? = nil,
            conditionalParentLabelMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            conditionalParentValue: String? = nil,
            conditionalParentValueMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            connectedObjectDetails: Docusign.Esignature.ConnectedObjectDetails? = nil,
            customTabId: String? = nil,
            customTabIdMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            disableAutoSize: String? = nil,
            disableAutoSizeMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            documentId: String? = nil,
            documentIdMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            extensionData: Docusign.Esignature.ExtensionData? = nil,
            font: String? = nil,
            fontColor: String? = nil,
            fontColorMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            fontMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            fontSize: String? = nil,
            fontSizeMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            formOrder: String? = nil,
            formOrderMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            formPageLabel: String? = nil,
            formPageLabelMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            formPageNumber: String? = nil,
            formPageNumberMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            formula: String? = nil,
            formulaMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            height: String? = nil,
            heightMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            hidden: String? = nil,
            hiddenMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            isPaymentAmountMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            italic: String? = nil,
            italicMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            localePolicy: Docusign.Esignature.LocalePolicyTab? = nil,
            locked: String? = nil,
            lockedMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            maxLength: String? = nil,
            maxLengthMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            mergeField: Docusign.Esignature.MergeField? = nil,
            mergeFieldXml: String? = nil,
            name: String? = nil,
            nameMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            originalValue: String? = nil,
            originalValueMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            pageNumber: String? = nil,
            pageNumberMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            paymentDetails: Docusign.Esignature.PaymentDetails? = nil,
            recipientId: String? = nil,
            recipientIdGuid: String? = nil,
            recipientIdGuidMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            recipientIdMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            requireAll: String? = nil,
            requireAllMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            required: String? = nil,
            requiredMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            requireInitialOnSharedChange: String? = nil,
            requireInitialOnSharedChangeMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            roundDecimalPlaces: String? = nil,
            roundDecimalPlacesMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            senderRequired: String? = nil,
            senderRequiredMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            shared: String? = nil,
            sharedMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            shareToRecipients: String? = nil,
            shareToRecipientsMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            smartContractInformation: Docusign.Esignature.SmartContractInformation? = nil,
            source: String? = nil,
            status: String? = nil,
            statusMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            tabFullyQualifiedPath: String? = nil,
            tabGroupLabels: [String]? = nil,
            tabGroupLabelsMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            tabId: String? = nil,
            tabIdMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            tabLabel: String? = nil,
            tabLabelMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            tabOrder: String? = nil,
            tabOrderMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            tabType: String? = nil,
            tabTypeMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            templateLocked: String? = nil,
            templateLockedMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            templateRequired: String? = nil,
            templateRequiredMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            tooltip: String? = nil,
            toolTipMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            underline: String? = nil,
            underlineMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            validationMessage: String? = nil,
            validationMessageMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            validationPattern: String? = nil,
            validationPatternMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            value: String? = nil,
            valueMetadata: Docusign.Esignature.PropertyMetadata? = nil,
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
            self.bold = bold
            self.boldMetadata = boldMetadata
            self.caption = caption
            self.captionMetadata = captionMetadata
            self.concealValueOnDocument = concealValueOnDocument
            self.concealValueOnDocumentMetadata = concealValueOnDocumentMetadata
            self.conditionalParentLabel = conditionalParentLabel
            self.conditionalParentLabelMetadata = conditionalParentLabelMetadata
            self.conditionalParentValue = conditionalParentValue
            self.conditionalParentValueMetadata = conditionalParentValueMetadata
            self.connectedObjectDetails = connectedObjectDetails
            self.customTabId = customTabId
            self.customTabIdMetadata = customTabIdMetadata
            self.disableAutoSize = disableAutoSize
            self.disableAutoSizeMetadata = disableAutoSizeMetadata
            self.documentId = documentId
            self.documentIdMetadata = documentIdMetadata
            self.errorDetails = errorDetails
            self.extensionData = extensionData
            self.font = font
            self.fontColor = fontColor
            self.fontColorMetadata = fontColorMetadata
            self.fontMetadata = fontMetadata
            self.fontSize = fontSize
            self.fontSizeMetadata = fontSizeMetadata
            self.formOrder = formOrder
            self.formOrderMetadata = formOrderMetadata
            self.formPageLabel = formPageLabel
            self.formPageLabelMetadata = formPageLabelMetadata
            self.formPageNumber = formPageNumber
            self.formPageNumberMetadata = formPageNumberMetadata
            self.formula = formula
            self.formulaMetadata = formulaMetadata
            self.height = height
            self.heightMetadata = heightMetadata
            self.hidden = hidden
            self.hiddenMetadata = hiddenMetadata
            self.isPaymentAmountMetadata = isPaymentAmountMetadata
            self.italic = italic
            self.italicMetadata = italicMetadata
            self.localePolicy = localePolicy
            self.locked = locked
            self.lockedMetadata = lockedMetadata
            self.maxLength = maxLength
            self.maxLengthMetadata = maxLengthMetadata
            self.mergeField = mergeField
            self.mergeFieldXml = mergeFieldXml
            self.name = name
            self.nameMetadata = nameMetadata
            self.originalValue = originalValue
            self.originalValueMetadata = originalValueMetadata
            self.pageNumber = pageNumber
            self.pageNumberMetadata = pageNumberMetadata
            self.paymentDetails = paymentDetails
            self.recipientId = recipientId
            self.recipientIdGuid = recipientIdGuid
            self.recipientIdGuidMetadata = recipientIdGuidMetadata
            self.recipientIdMetadata = recipientIdMetadata
            self.requireAll = requireAll
            self.requireAllMetadata = requireAllMetadata
            self.required = required
            self.requiredMetadata = requiredMetadata
            self.requireInitialOnSharedChange = requireInitialOnSharedChange
            self.requireInitialOnSharedChangeMetadata = requireInitialOnSharedChangeMetadata
            self.roundDecimalPlaces = roundDecimalPlaces
            self.roundDecimalPlacesMetadata = roundDecimalPlacesMetadata
            self.senderRequired = senderRequired
            self.senderRequiredMetadata = senderRequiredMetadata
            self.shared = shared
            self.sharedMetadata = sharedMetadata
            self.shareToRecipients = shareToRecipients
            self.shareToRecipientsMetadata = shareToRecipientsMetadata
            self.smartContractInformation = smartContractInformation
            self.source = source
            self.status = status
            self.statusMetadata = statusMetadata
            self.tabFullyQualifiedPath = tabFullyQualifiedPath
            self.tabGroupLabels = tabGroupLabels
            self.tabGroupLabelsMetadata = tabGroupLabelsMetadata
            self.tabId = tabId
            self.tabIdMetadata = tabIdMetadata
            self.tabLabel = tabLabel
            self.tabLabelMetadata = tabLabelMetadata
            self.tabOrder = tabOrder
            self.tabOrderMetadata = tabOrderMetadata
            self.tabType = tabType
            self.tabTypeMetadata = tabTypeMetadata
            self.templateLocked = templateLocked
            self.templateLockedMetadata = templateLockedMetadata
            self.templateRequired = templateRequired
            self.templateRequiredMetadata = templateRequiredMetadata
            self.tooltip = tooltip
            self.toolTipMetadata = toolTipMetadata
            self.underline = underline
            self.underlineMetadata = underlineMetadata
            self.validationMessage = validationMessage
            self.validationMessageMetadata = validationMessageMetadata
            self.validationPattern = validationPattern
            self.validationPatternMetadata = validationPatternMetadata
            self.value = value
            self.valueMetadata = valueMetadata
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
