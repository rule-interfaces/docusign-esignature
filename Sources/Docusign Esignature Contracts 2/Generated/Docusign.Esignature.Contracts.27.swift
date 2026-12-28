import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts2.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TabDefinitions: TabDefinitions.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: DocusignEsignatureContracts2.Accounts.TabDefinitions.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TabMetadataList
            func create(accountId: String, _ request: DocusignEsignatureContracts2.Accounts.TabDefinitions.Request.Create) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TabMetadata
            func get(accountId: String, customTabId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TabMetadata
            func update(
                accountId: String,
                customTabId: String,
                _ request: DocusignEsignatureContracts2.Accounts.TabDefinitions.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TabMetadata
            func delete(accountId: String, customTabId: String) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.TabDefinitions: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.TabDefinitions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "tab_definitions"
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.TabDefinitions.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.TabDefinitions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "tab_definitions"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.TabDefinitions.Request.Create.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.TabDefinitions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "tab_definitions"
        \.customTabId
    }
}

extension DocusignEsignatureContracts2.Accounts.TabDefinitions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "tab_definitions"
        \.customTabId
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.TabDefinitions.Request.Update.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.TabDefinitions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "tab_definitions"
        \.customTabId
    }
}

extension DocusignEsignatureContracts2.Accounts.TabDefinitions {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.TabDefinitions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var customTabOnly: String?

        public init(customTabOnly: String? = nil) {
            self.customTabOnly = customTabOnly
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.TabDefinitions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var anchor: String?
        @Named("anchorCaseSensitive")
        public var anchorCaseSensitive: String?
        @Named("anchorHorizontalAlignment")
        public var anchorHorizontalAlignment: String?
        @Named("anchorIgnoreIfNotPresent")
        public var anchorIgnoreIfNotPresent: String?
        @Named("anchorMatchWholeWord")
        public var anchorMatchWholeWord: String?
        @Named("anchorUnits")
        public var anchorUnits: String?
        @Named("anchorXOffset")
        public var anchorXOffset: String?
        @Named("anchorYOffset")
        public var anchorYOffset: String?
        public var bold: String?
        public var collaborative: String?
        @Named("concealValueOnDocument")
        public var concealValueOnDocument: String?
        @Named("createdByDisplayName")
        public var createdByDisplayName: String?
        @Named("createdByUserId")
        public var createdByUserId: String?
        @Named("customTabId")
        public var customTabId: String?
        @Named("disableAutoSize")
        public var disableAutoSize: String?
        public var editable: String?
        public var font: String?
        @Named("fontColor")
        public var fontColor: String?
        @Named("fontSize")
        public var fontSize: String?
        public var height: String?
        @Named("includedInEmail")
        public var includedInEmail: String?
        @Named("initialValue")
        public var initialValue: String?
        public var italic: String?
        public var items: [String]?
        @Named("lastModified")
        public var lastModified: String?
        @Named("lastModifiedByDisplayName")
        public var lastModifiedByDisplayName: String?
        @Named("lastModifiedByUserId")
        public var lastModifiedByUserId: String?
        @Named("localePolicy")
        public var localePolicy: Docusign.Esignature.LocalePolicyTab?
        public var locked: String?
        @Named("maximumLength")
        public var maximumLength: String?
        @Named("maxNumericalValue")
        public var maxNumericalValue: String?
        @Named("mergeField")
        public var mergeField: Docusign.Esignature.MergeField?
        @Named("minNumericalValue")
        public var minNumericalValue: String?
        public var name: String?
        @Named("numericalValue")
        public var numericalValue: String?
        @Named("paymentItemCode")
        public var paymentItemCode: String?
        @Named("paymentItemDescription")
        public var paymentItemDescription: String?
        @Named("paymentItemName")
        public var paymentItemName: String?
        @Named("requireAll")
        public var requireAll: String?
        public var required: String?
        @Named("requireInitialOnSharedChange")
        public var requireInitialOnSharedChange: String?
        @Named("scaleValue")
        public var scaleValue: String?
        public var selected: String?
        public var shared: String?
        @Named("signatureProviderId")
        public var signatureProviderId: String?
        @Named("stampType")
        public var stampType: String?
        @Named("stampTypeMetadata")
        public var stampTypeMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("tabLabel")
        public var tabLabel: String?
        public var type: String?
        public var underline: String?
        @Named("validationMessage")
        public var validationMessage: String?
        @Named("validationPattern")
        public var validationPattern: String?
        @Named("validationType")
        public var validationType: String?
        public var width: String?

        @inline(never)
        public init(
            anchor: String? = nil,
            anchorCaseSensitive: String? = nil,
            anchorHorizontalAlignment: String? = nil,
            anchorIgnoreIfNotPresent: String? = nil,
            anchorMatchWholeWord: String? = nil,
            anchorUnits: String? = nil,
            anchorXOffset: String? = nil,
            anchorYOffset: String? = nil,
            bold: String? = nil,
            collaborative: String? = nil,
            concealValueOnDocument: String? = nil,
            createdByDisplayName: String? = nil,
            createdByUserId: String? = nil,
            customTabId: String? = nil,
            disableAutoSize: String? = nil,
            editable: String? = nil,
            font: String? = nil,
            fontColor: String? = nil,
            fontSize: String? = nil,
            height: String? = nil,
            includedInEmail: String? = nil,
            initialValue: String? = nil,
            italic: String? = nil,
            items: [String]? = nil,
            lastModified: String? = nil,
            lastModifiedByDisplayName: String? = nil,
            lastModifiedByUserId: String? = nil,
            localePolicy: Docusign.Esignature.LocalePolicyTab? = nil,
            locked: String? = nil,
            maximumLength: String? = nil,
            maxNumericalValue: String? = nil,
            mergeField: Docusign.Esignature.MergeField? = nil,
            minNumericalValue: String? = nil,
            name: String? = nil,
            numericalValue: String? = nil,
            paymentItemCode: String? = nil,
            paymentItemDescription: String? = nil,
            paymentItemName: String? = nil,
            requireAll: String? = nil,
            required: String? = nil,
            requireInitialOnSharedChange: String? = nil,
            scaleValue: String? = nil,
            selected: String? = nil,
            shared: String? = nil,
            signatureProviderId: String? = nil,
            stampType: String? = nil,
            stampTypeMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            tabLabel: String? = nil,
            type: String? = nil,
            underline: String? = nil,
            validationMessage: String? = nil,
            validationPattern: String? = nil,
            validationType: String? = nil,
            width: String? = nil
        ) {
            self.anchor = anchor
            self.anchorCaseSensitive = anchorCaseSensitive
            self.anchorHorizontalAlignment = anchorHorizontalAlignment
            self.anchorIgnoreIfNotPresent = anchorIgnoreIfNotPresent
            self.anchorMatchWholeWord = anchorMatchWholeWord
            self.anchorUnits = anchorUnits
            self.anchorXOffset = anchorXOffset
            self.anchorYOffset = anchorYOffset
            self.bold = bold
            self.collaborative = collaborative
            self.concealValueOnDocument = concealValueOnDocument
            self.createdByDisplayName = createdByDisplayName
            self.createdByUserId = createdByUserId
            self.customTabId = customTabId
            self.disableAutoSize = disableAutoSize
            self.editable = editable
            self.font = font
            self.fontColor = fontColor
            self.fontSize = fontSize
            self.height = height
            self.includedInEmail = includedInEmail
            self.initialValue = initialValue
            self.italic = italic
            self.items = items
            self.lastModified = lastModified
            self.lastModifiedByDisplayName = lastModifiedByDisplayName
            self.lastModifiedByUserId = lastModifiedByUserId
            self.localePolicy = localePolicy
            self.locked = locked
            self.maximumLength = maximumLength
            self.maxNumericalValue = maxNumericalValue
            self.mergeField = mergeField
            self.minNumericalValue = minNumericalValue
            self.name = name
            self.numericalValue = numericalValue
            self.paymentItemCode = paymentItemCode
            self.paymentItemDescription = paymentItemDescription
            self.paymentItemName = paymentItemName
            self.requireAll = requireAll
            self.required = required
            self.requireInitialOnSharedChange = requireInitialOnSharedChange
            self.scaleValue = scaleValue
            self.selected = selected
            self.shared = shared
            self.signatureProviderId = signatureProviderId
            self.stampType = stampType
            self.stampTypeMetadata = stampTypeMetadata
            self.tabLabel = tabLabel
            self.type = type
            self.underline = underline
            self.validationMessage = validationMessage
            self.validationPattern = validationPattern
            self.validationType = validationType
            self.width = width
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.TabDefinitions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var anchor: String?
        @Named("anchorCaseSensitive")
        public var anchorCaseSensitive: String?
        @Named("anchorHorizontalAlignment")
        public var anchorHorizontalAlignment: String?
        @Named("anchorIgnoreIfNotPresent")
        public var anchorIgnoreIfNotPresent: String?
        @Named("anchorMatchWholeWord")
        public var anchorMatchWholeWord: String?
        @Named("anchorUnits")
        public var anchorUnits: String?
        @Named("anchorXOffset")
        public var anchorXOffset: String?
        @Named("anchorYOffset")
        public var anchorYOffset: String?
        public var bold: String?
        public var collaborative: String?
        @Named("concealValueOnDocument")
        public var concealValueOnDocument: String?
        @Named("createdByDisplayName")
        public var createdByDisplayName: String?
        @Named("createdByUserId")
        public var createdByUserId: String?
        @Named("customTabId")
        public var customTabId: String?
        @Named("disableAutoSize")
        public var disableAutoSize: String?
        public var editable: String?
        public var font: String?
        @Named("fontColor")
        public var fontColor: String?
        @Named("fontSize")
        public var fontSize: String?
        public var height: String?
        @Named("includedInEmail")
        public var includedInEmail: String?
        @Named("initialValue")
        public var initialValue: String?
        public var italic: String?
        public var items: [String]?
        @Named("lastModified")
        public var lastModified: String?
        @Named("lastModifiedByDisplayName")
        public var lastModifiedByDisplayName: String?
        @Named("lastModifiedByUserId")
        public var lastModifiedByUserId: String?
        @Named("localePolicy")
        public var localePolicy: Docusign.Esignature.LocalePolicyTab?
        public var locked: String?
        @Named("maximumLength")
        public var maximumLength: String?
        @Named("maxNumericalValue")
        public var maxNumericalValue: String?
        @Named("mergeField")
        public var mergeField: Docusign.Esignature.MergeField?
        @Named("minNumericalValue")
        public var minNumericalValue: String?
        public var name: String?
        @Named("numericalValue")
        public var numericalValue: String?
        @Named("paymentItemCode")
        public var paymentItemCode: String?
        @Named("paymentItemDescription")
        public var paymentItemDescription: String?
        @Named("paymentItemName")
        public var paymentItemName: String?
        @Named("requireAll")
        public var requireAll: String?
        public var required: String?
        @Named("requireInitialOnSharedChange")
        public var requireInitialOnSharedChange: String?
        @Named("scaleValue")
        public var scaleValue: String?
        public var selected: String?
        public var shared: String?
        @Named("signatureProviderId")
        public var signatureProviderId: String?
        @Named("stampType")
        public var stampType: String?
        @Named("stampTypeMetadata")
        public var stampTypeMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("tabLabel")
        public var tabLabel: String?
        public var type: String?
        public var underline: String?
        @Named("validationMessage")
        public var validationMessage: String?
        @Named("validationPattern")
        public var validationPattern: String?
        @Named("validationType")
        public var validationType: String?
        public var width: String?

        @inline(never)
        public init(
            anchor: String? = nil,
            anchorCaseSensitive: String? = nil,
            anchorHorizontalAlignment: String? = nil,
            anchorIgnoreIfNotPresent: String? = nil,
            anchorMatchWholeWord: String? = nil,
            anchorUnits: String? = nil,
            anchorXOffset: String? = nil,
            anchorYOffset: String? = nil,
            bold: String? = nil,
            collaborative: String? = nil,
            concealValueOnDocument: String? = nil,
            createdByDisplayName: String? = nil,
            createdByUserId: String? = nil,
            customTabId: String? = nil,
            disableAutoSize: String? = nil,
            editable: String? = nil,
            font: String? = nil,
            fontColor: String? = nil,
            fontSize: String? = nil,
            height: String? = nil,
            includedInEmail: String? = nil,
            initialValue: String? = nil,
            italic: String? = nil,
            items: [String]? = nil,
            lastModified: String? = nil,
            lastModifiedByDisplayName: String? = nil,
            lastModifiedByUserId: String? = nil,
            localePolicy: Docusign.Esignature.LocalePolicyTab? = nil,
            locked: String? = nil,
            maximumLength: String? = nil,
            maxNumericalValue: String? = nil,
            mergeField: Docusign.Esignature.MergeField? = nil,
            minNumericalValue: String? = nil,
            name: String? = nil,
            numericalValue: String? = nil,
            paymentItemCode: String? = nil,
            paymentItemDescription: String? = nil,
            paymentItemName: String? = nil,
            requireAll: String? = nil,
            required: String? = nil,
            requireInitialOnSharedChange: String? = nil,
            scaleValue: String? = nil,
            selected: String? = nil,
            shared: String? = nil,
            signatureProviderId: String? = nil,
            stampType: String? = nil,
            stampTypeMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            tabLabel: String? = nil,
            type: String? = nil,
            underline: String? = nil,
            validationMessage: String? = nil,
            validationPattern: String? = nil,
            validationType: String? = nil,
            width: String? = nil
        ) {
            self.anchor = anchor
            self.anchorCaseSensitive = anchorCaseSensitive
            self.anchorHorizontalAlignment = anchorHorizontalAlignment
            self.anchorIgnoreIfNotPresent = anchorIgnoreIfNotPresent
            self.anchorMatchWholeWord = anchorMatchWholeWord
            self.anchorUnits = anchorUnits
            self.anchorXOffset = anchorXOffset
            self.anchorYOffset = anchorYOffset
            self.bold = bold
            self.collaborative = collaborative
            self.concealValueOnDocument = concealValueOnDocument
            self.createdByDisplayName = createdByDisplayName
            self.createdByUserId = createdByUserId
            self.customTabId = customTabId
            self.disableAutoSize = disableAutoSize
            self.editable = editable
            self.font = font
            self.fontColor = fontColor
            self.fontSize = fontSize
            self.height = height
            self.includedInEmail = includedInEmail
            self.initialValue = initialValue
            self.italic = italic
            self.items = items
            self.lastModified = lastModified
            self.lastModifiedByDisplayName = lastModifiedByDisplayName
            self.lastModifiedByUserId = lastModifiedByUserId
            self.localePolicy = localePolicy
            self.locked = locked
            self.maximumLength = maximumLength
            self.maxNumericalValue = maxNumericalValue
            self.mergeField = mergeField
            self.minNumericalValue = minNumericalValue
            self.name = name
            self.numericalValue = numericalValue
            self.paymentItemCode = paymentItemCode
            self.paymentItemDescription = paymentItemDescription
            self.paymentItemName = paymentItemName
            self.requireAll = requireAll
            self.required = required
            self.requireInitialOnSharedChange = requireInitialOnSharedChange
            self.scaleValue = scaleValue
            self.selected = selected
            self.shared = shared
            self.signatureProviderId = signatureProviderId
            self.stampType = stampType
            self.stampTypeMetadata = stampTypeMetadata
            self.tabLabel = tabLabel
            self.type = type
            self.underline = underline
            self.validationMessage = validationMessage
            self.validationPattern = validationPattern
            self.validationType = validationType
            self.width = width
        }
    }
}
