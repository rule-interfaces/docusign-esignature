import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Radio: Hashable, Sendable, JSON.Coded {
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
        @Named("connectedObjectDetails")
        public var connectedObjectDetails: Docusign.Esignature.ConnectedObjectDetails?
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
        public var italic: String?
        @Named("italicMetadata")
        public var italicMetadata: Docusign.Esignature.PropertyMetadata?
        public var locked: String?
        @Named("lockedMetadata")
        public var lockedMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("mergeFieldXml")
        public var mergeFieldXml: String?
        @Named("pageNumber")
        public var pageNumber: String?
        @Named("pageNumberMetadata")
        public var pageNumberMetadata: Docusign.Esignature.PropertyMetadata?
        public var required: String?
        @Named("requiredMetadata")
        public var requiredMetadata: Docusign.Esignature.PropertyMetadata?
        public var selected: String?
        @Named("selectedMetadata")
        public var selectedMetadata: Docusign.Esignature.PropertyMetadata?
        public var status: String?
        @Named("statusMetadata")
        public var statusMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("tabFullyQualifiedPath")
        public var tabFullyQualifiedPath: String?
        @Named("tabId")
        public var tabId: String?
        @Named("tabIdMetadata")
        public var tabIdMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("tabOrder")
        public var tabOrder: String?
        @Named("tabOrderMetadata")
        public var tabOrderMetadata: Docusign.Esignature.PropertyMetadata?
        public var underline: String?
        @Named("underlineMetadata")
        public var underlineMetadata: Docusign.Esignature.PropertyMetadata?
        public var value: String?
        @Named("valueMetadata")
        public var valueMetadata: Docusign.Esignature.PropertyMetadata?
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
            connectedObjectDetails: Docusign.Esignature.ConnectedObjectDetails? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            extensionData: Docusign.Esignature.ExtensionData? = nil,
            font: String? = nil,
            fontColor: String? = nil,
            fontColorMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            fontMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            fontSize: String? = nil,
            fontSizeMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            italic: String? = nil,
            italicMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            locked: String? = nil,
            lockedMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            mergeFieldXml: String? = nil,
            pageNumber: String? = nil,
            pageNumberMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            required: String? = nil,
            requiredMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            selected: String? = nil,
            selectedMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            status: String? = nil,
            statusMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            tabFullyQualifiedPath: String? = nil,
            tabId: String? = nil,
            tabIdMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            tabOrder: String? = nil,
            tabOrderMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            underline: String? = nil,
            underlineMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            value: String? = nil,
            valueMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            xPosition: String? = nil,
            xPositionMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            yPosition: String? = nil,
            yPositionMetadata: Docusign.Esignature.PropertyMetadata? = nil
        ) {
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
            self.connectedObjectDetails = connectedObjectDetails
            self.errorDetails = errorDetails
            self.extensionData = extensionData
            self.font = font
            self.fontColor = fontColor
            self.fontColorMetadata = fontColorMetadata
            self.fontMetadata = fontMetadata
            self.fontSize = fontSize
            self.fontSizeMetadata = fontSizeMetadata
            self.italic = italic
            self.italicMetadata = italicMetadata
            self.locked = locked
            self.lockedMetadata = lockedMetadata
            self.mergeFieldXml = mergeFieldXml
            self.pageNumber = pageNumber
            self.pageNumberMetadata = pageNumberMetadata
            self.required = required
            self.requiredMetadata = requiredMetadata
            self.selected = selected
            self.selectedMetadata = selectedMetadata
            self.status = status
            self.statusMetadata = statusMetadata
            self.tabFullyQualifiedPath = tabFullyQualifiedPath
            self.tabId = tabId
            self.tabIdMetadata = tabIdMetadata
            self.tabOrder = tabOrder
            self.tabOrderMetadata = tabOrderMetadata
            self.underline = underline
            self.underlineMetadata = underlineMetadata
            self.value = value
            self.valueMetadata = valueMetadata
            self.xPosition = xPosition
            self.xPositionMetadata = xPositionMetadata
            self.yPosition = yPosition
            self.yPositionMetadata = yPositionMetadata
        }
    }
}
