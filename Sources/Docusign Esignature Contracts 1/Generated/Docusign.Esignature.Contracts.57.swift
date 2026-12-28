import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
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

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tabs: Tabs.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                envelopeId: String,
                recipientId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs.Request.GetQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeRecipientTabs
            func create(
                accountId: String,
                envelopeId: String,
                recipientId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeRecipientTabs
            func update(
                accountId: String,
                envelopeId: String,
                recipientId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeRecipientTabs
            func delete(
                accountId: String,
                envelopeId: String,
                recipientId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs.Request.Delete
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeRecipientTabs
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "recipients"
        \.recipientId
        "tabs"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs.Request.GetQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "recipients"
        \.recipientId
        "tabs"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs.Request.Create.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "recipients"
        \.recipientId
        "tabs"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs.Request.Update.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "recipients"
        \.recipientId
        "tabs"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs.Request.Delete.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeAnchorTabLocations: String?
        public var includeMetadata: String?

        public init(includeAnchorTabLocations: String? = nil, includeMetadata: String? = nil) {
            self.includeAnchorTabLocations = includeAnchorTabLocations
            self.includeMetadata = includeMetadata
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("approveTabs")
        public var approveTabs: [Docusign.Esignature.Approve]?
        @Named("checkboxTabs")
        public var checkboxTabs: [Docusign.Esignature.Checkbox]?
        @Named("commentThreadTabs")
        public var commentThreadTabs: [Docusign.Esignature.CommentThread]?
        @Named("commissionCountyTabs")
        public var commissionCountyTabs: [Docusign.Esignature.CommissionCounty]?
        @Named("commissionExpirationTabs")
        public var commissionExpirationTabs: [Docusign.Esignature.CommissionExpiration]?
        @Named("commissionNumberTabs")
        public var commissionNumberTabs: [Docusign.Esignature.CommissionNumber]?
        @Named("commissionStateTabs")
        public var commissionStateTabs: [Docusign.Esignature.CommissionState]?
        @Named("companyTabs")
        public var companyTabs: [Docusign.Esignature.Company]?
        @Named("dateSignedTabs")
        public var dateSignedTabs: [Docusign.Esignature.DateSigned]?
        @Named("dateTabs")
        public var dateTabs: [Docusign.Esignature.Date]?
        @Named("declineTabs")
        public var declineTabs: [Docusign.Esignature.Decline]?
        @Named("drawTabs")
        public var drawTabs: [Docusign.Esignature.Draw]?
        @Named("emailAddressTabs")
        public var emailAddressTabs: [Docusign.Esignature.EmailAddress]?
        @Named("emailTabs")
        public var emailTabs: [Docusign.Esignature.Email]?
        @Named("envelopeIdTabs")
        public var envelopeIdTabs: [Docusign.Esignature.EnvelopeId]?
        @Named("firstNameTabs")
        public var firstNameTabs: [Docusign.Esignature.FirstName]?
        @Named("formulaTabs")
        public var formulaTabs: [Docusign.Esignature.FormulaTab]?
        @Named("fullNameTabs")
        public var fullNameTabs: [Docusign.Esignature.FullName]?
        @Named("initialHereTabs")
        public var initialHereTabs: [Docusign.Esignature.InitialHere]?
        @Named("lastNameTabs")
        public var lastNameTabs: [Docusign.Esignature.LastName]?
        @Named("listTabs")
        public var listTabs: [Docusign.Esignature.List]?
        @Named("notarizeTabs")
        public var notarizeTabs: [Docusign.Esignature.Notarize]?
        @Named("notarySealTabs")
        public var notarySealTabs: [Docusign.Esignature.NotarySeal]?
        @Named("noteTabs")
        public var noteTabs: [Docusign.Esignature.Note]?
        @Named("numberTabs")
        public var numberTabs: [Docusign.Esignature.Number]?
        @Named("numericalTabs")
        public var numericalTabs: [Docusign.Esignature.Numerical]?
        @Named("phoneNumberTabs")
        public var phoneNumberTabs: [Docusign.Esignature.PhoneNumber]?
        @Named("polyLineOverlayTabs")
        public var polyLineOverlayTabs: [Docusign.Esignature.PolyLineOverlay]?
        @Named("prefillTabs")
        public var prefillTabs: Docusign.Esignature.PrefillTabs?
        @Named("radioGroupTabs")
        public var radioGroupTabs: [Docusign.Esignature.RadioGroup]?
        @Named("signerAttachmentTabs")
        public var signerAttachmentTabs: [Docusign.Esignature.SignerAttachment]?
        @Named("signHereTabs")
        public var signHereTabs: [Docusign.Esignature.SignHere]?
        @Named("smartSectionTabs")
        public var smartSectionTabs: [Docusign.Esignature.SmartSection]?
        @Named("ssnTabs")
        public var ssnTabs: [Docusign.Esignature.Ssn]?
        @Named("tabGroups")
        public var tabGroups: [Docusign.Esignature.TabGroup]?
        @Named("textTabs")
        public var textTabs: [Docusign.Esignature.Text]?
        @Named("titleTabs")
        public var titleTabs: [Docusign.Esignature.Title]?
        @Named("viewTabs")
        public var viewTabs: [Docusign.Esignature.View]?
        @Named("zipTabs")
        public var zipTabs: [Docusign.Esignature.Zip]?

        public init(
            approveTabs: [Docusign.Esignature.Approve]? = nil,
            checkboxTabs: [Docusign.Esignature.Checkbox]? = nil,
            commentThreadTabs: [Docusign.Esignature.CommentThread]? = nil,
            commissionCountyTabs: [Docusign.Esignature.CommissionCounty]? = nil,
            commissionExpirationTabs: [Docusign.Esignature.CommissionExpiration]? = nil,
            commissionNumberTabs: [Docusign.Esignature.CommissionNumber]? = nil,
            commissionStateTabs: [Docusign.Esignature.CommissionState]? = nil,
            companyTabs: [Docusign.Esignature.Company]? = nil,
            dateSignedTabs: [Docusign.Esignature.DateSigned]? = nil,
            dateTabs: [Docusign.Esignature.Date]? = nil,
            declineTabs: [Docusign.Esignature.Decline]? = nil,
            drawTabs: [Docusign.Esignature.Draw]? = nil,
            emailAddressTabs: [Docusign.Esignature.EmailAddress]? = nil,
            emailTabs: [Docusign.Esignature.Email]? = nil,
            envelopeIdTabs: [Docusign.Esignature.EnvelopeId]? = nil,
            firstNameTabs: [Docusign.Esignature.FirstName]? = nil,
            formulaTabs: [Docusign.Esignature.FormulaTab]? = nil,
            fullNameTabs: [Docusign.Esignature.FullName]? = nil,
            initialHereTabs: [Docusign.Esignature.InitialHere]? = nil,
            lastNameTabs: [Docusign.Esignature.LastName]? = nil,
            listTabs: [Docusign.Esignature.List]? = nil,
            notarizeTabs: [Docusign.Esignature.Notarize]? = nil,
            notarySealTabs: [Docusign.Esignature.NotarySeal]? = nil,
            noteTabs: [Docusign.Esignature.Note]? = nil,
            numberTabs: [Docusign.Esignature.Number]? = nil,
            numericalTabs: [Docusign.Esignature.Numerical]? = nil,
            phoneNumberTabs: [Docusign.Esignature.PhoneNumber]? = nil,
            polyLineOverlayTabs: [Docusign.Esignature.PolyLineOverlay]? = nil,
            prefillTabs: Docusign.Esignature.PrefillTabs? = nil,
            radioGroupTabs: [Docusign.Esignature.RadioGroup]? = nil,
            signerAttachmentTabs: [Docusign.Esignature.SignerAttachment]? = nil,
            signHereTabs: [Docusign.Esignature.SignHere]? = nil,
            smartSectionTabs: [Docusign.Esignature.SmartSection]? = nil,
            ssnTabs: [Docusign.Esignature.Ssn]? = nil,
            tabGroups: [Docusign.Esignature.TabGroup]? = nil,
            textTabs: [Docusign.Esignature.Text]? = nil,
            titleTabs: [Docusign.Esignature.Title]? = nil,
            viewTabs: [Docusign.Esignature.View]? = nil,
            zipTabs: [Docusign.Esignature.Zip]? = nil
        ) {
            self.approveTabs = approveTabs
            self.checkboxTabs = checkboxTabs
            self.commentThreadTabs = commentThreadTabs
            self.commissionCountyTabs = commissionCountyTabs
            self.commissionExpirationTabs = commissionExpirationTabs
            self.commissionNumberTabs = commissionNumberTabs
            self.commissionStateTabs = commissionStateTabs
            self.companyTabs = companyTabs
            self.dateSignedTabs = dateSignedTabs
            self.dateTabs = dateTabs
            self.declineTabs = declineTabs
            self.drawTabs = drawTabs
            self.emailAddressTabs = emailAddressTabs
            self.emailTabs = emailTabs
            self.envelopeIdTabs = envelopeIdTabs
            self.firstNameTabs = firstNameTabs
            self.formulaTabs = formulaTabs
            self.fullNameTabs = fullNameTabs
            self.initialHereTabs = initialHereTabs
            self.lastNameTabs = lastNameTabs
            self.listTabs = listTabs
            self.notarizeTabs = notarizeTabs
            self.notarySealTabs = notarySealTabs
            self.noteTabs = noteTabs
            self.numberTabs = numberTabs
            self.numericalTabs = numericalTabs
            self.phoneNumberTabs = phoneNumberTabs
            self.polyLineOverlayTabs = polyLineOverlayTabs
            self.prefillTabs = prefillTabs
            self.radioGroupTabs = radioGroupTabs
            self.signerAttachmentTabs = signerAttachmentTabs
            self.signHereTabs = signHereTabs
            self.smartSectionTabs = smartSectionTabs
            self.ssnTabs = ssnTabs
            self.tabGroups = tabGroups
            self.textTabs = textTabs
            self.titleTabs = titleTabs
            self.viewTabs = viewTabs
            self.zipTabs = zipTabs
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("approveTabs")
        public var approveTabs: [Docusign.Esignature.Approve]?
        @Named("checkboxTabs")
        public var checkboxTabs: [Docusign.Esignature.Checkbox]?
        @Named("commentThreadTabs")
        public var commentThreadTabs: [Docusign.Esignature.CommentThread]?
        @Named("commissionCountyTabs")
        public var commissionCountyTabs: [Docusign.Esignature.CommissionCounty]?
        @Named("commissionExpirationTabs")
        public var commissionExpirationTabs: [Docusign.Esignature.CommissionExpiration]?
        @Named("commissionNumberTabs")
        public var commissionNumberTabs: [Docusign.Esignature.CommissionNumber]?
        @Named("commissionStateTabs")
        public var commissionStateTabs: [Docusign.Esignature.CommissionState]?
        @Named("companyTabs")
        public var companyTabs: [Docusign.Esignature.Company]?
        @Named("dateSignedTabs")
        public var dateSignedTabs: [Docusign.Esignature.DateSigned]?
        @Named("dateTabs")
        public var dateTabs: [Docusign.Esignature.Date]?
        @Named("declineTabs")
        public var declineTabs: [Docusign.Esignature.Decline]?
        @Named("drawTabs")
        public var drawTabs: [Docusign.Esignature.Draw]?
        @Named("emailAddressTabs")
        public var emailAddressTabs: [Docusign.Esignature.EmailAddress]?
        @Named("emailTabs")
        public var emailTabs: [Docusign.Esignature.Email]?
        @Named("envelopeIdTabs")
        public var envelopeIdTabs: [Docusign.Esignature.EnvelopeId]?
        @Named("firstNameTabs")
        public var firstNameTabs: [Docusign.Esignature.FirstName]?
        @Named("formulaTabs")
        public var formulaTabs: [Docusign.Esignature.FormulaTab]?
        @Named("fullNameTabs")
        public var fullNameTabs: [Docusign.Esignature.FullName]?
        @Named("initialHereTabs")
        public var initialHereTabs: [Docusign.Esignature.InitialHere]?
        @Named("lastNameTabs")
        public var lastNameTabs: [Docusign.Esignature.LastName]?
        @Named("listTabs")
        public var listTabs: [Docusign.Esignature.List]?
        @Named("notarizeTabs")
        public var notarizeTabs: [Docusign.Esignature.Notarize]?
        @Named("notarySealTabs")
        public var notarySealTabs: [Docusign.Esignature.NotarySeal]?
        @Named("noteTabs")
        public var noteTabs: [Docusign.Esignature.Note]?
        @Named("numberTabs")
        public var numberTabs: [Docusign.Esignature.Number]?
        @Named("numericalTabs")
        public var numericalTabs: [Docusign.Esignature.Numerical]?
        @Named("phoneNumberTabs")
        public var phoneNumberTabs: [Docusign.Esignature.PhoneNumber]?
        @Named("polyLineOverlayTabs")
        public var polyLineOverlayTabs: [Docusign.Esignature.PolyLineOverlay]?
        @Named("prefillTabs")
        public var prefillTabs: Docusign.Esignature.PrefillTabs?
        @Named("radioGroupTabs")
        public var radioGroupTabs: [Docusign.Esignature.RadioGroup]?
        @Named("signerAttachmentTabs")
        public var signerAttachmentTabs: [Docusign.Esignature.SignerAttachment]?
        @Named("signHereTabs")
        public var signHereTabs: [Docusign.Esignature.SignHere]?
        @Named("smartSectionTabs")
        public var smartSectionTabs: [Docusign.Esignature.SmartSection]?
        @Named("ssnTabs")
        public var ssnTabs: [Docusign.Esignature.Ssn]?
        @Named("tabGroups")
        public var tabGroups: [Docusign.Esignature.TabGroup]?
        @Named("textTabs")
        public var textTabs: [Docusign.Esignature.Text]?
        @Named("titleTabs")
        public var titleTabs: [Docusign.Esignature.Title]?
        @Named("viewTabs")
        public var viewTabs: [Docusign.Esignature.View]?
        @Named("zipTabs")
        public var zipTabs: [Docusign.Esignature.Zip]?

        public init(
            approveTabs: [Docusign.Esignature.Approve]? = nil,
            checkboxTabs: [Docusign.Esignature.Checkbox]? = nil,
            commentThreadTabs: [Docusign.Esignature.CommentThread]? = nil,
            commissionCountyTabs: [Docusign.Esignature.CommissionCounty]? = nil,
            commissionExpirationTabs: [Docusign.Esignature.CommissionExpiration]? = nil,
            commissionNumberTabs: [Docusign.Esignature.CommissionNumber]? = nil,
            commissionStateTabs: [Docusign.Esignature.CommissionState]? = nil,
            companyTabs: [Docusign.Esignature.Company]? = nil,
            dateSignedTabs: [Docusign.Esignature.DateSigned]? = nil,
            dateTabs: [Docusign.Esignature.Date]? = nil,
            declineTabs: [Docusign.Esignature.Decline]? = nil,
            drawTabs: [Docusign.Esignature.Draw]? = nil,
            emailAddressTabs: [Docusign.Esignature.EmailAddress]? = nil,
            emailTabs: [Docusign.Esignature.Email]? = nil,
            envelopeIdTabs: [Docusign.Esignature.EnvelopeId]? = nil,
            firstNameTabs: [Docusign.Esignature.FirstName]? = nil,
            formulaTabs: [Docusign.Esignature.FormulaTab]? = nil,
            fullNameTabs: [Docusign.Esignature.FullName]? = nil,
            initialHereTabs: [Docusign.Esignature.InitialHere]? = nil,
            lastNameTabs: [Docusign.Esignature.LastName]? = nil,
            listTabs: [Docusign.Esignature.List]? = nil,
            notarizeTabs: [Docusign.Esignature.Notarize]? = nil,
            notarySealTabs: [Docusign.Esignature.NotarySeal]? = nil,
            noteTabs: [Docusign.Esignature.Note]? = nil,
            numberTabs: [Docusign.Esignature.Number]? = nil,
            numericalTabs: [Docusign.Esignature.Numerical]? = nil,
            phoneNumberTabs: [Docusign.Esignature.PhoneNumber]? = nil,
            polyLineOverlayTabs: [Docusign.Esignature.PolyLineOverlay]? = nil,
            prefillTabs: Docusign.Esignature.PrefillTabs? = nil,
            radioGroupTabs: [Docusign.Esignature.RadioGroup]? = nil,
            signerAttachmentTabs: [Docusign.Esignature.SignerAttachment]? = nil,
            signHereTabs: [Docusign.Esignature.SignHere]? = nil,
            smartSectionTabs: [Docusign.Esignature.SmartSection]? = nil,
            ssnTabs: [Docusign.Esignature.Ssn]? = nil,
            tabGroups: [Docusign.Esignature.TabGroup]? = nil,
            textTabs: [Docusign.Esignature.Text]? = nil,
            titleTabs: [Docusign.Esignature.Title]? = nil,
            viewTabs: [Docusign.Esignature.View]? = nil,
            zipTabs: [Docusign.Esignature.Zip]? = nil
        ) {
            self.approveTabs = approveTabs
            self.checkboxTabs = checkboxTabs
            self.commentThreadTabs = commentThreadTabs
            self.commissionCountyTabs = commissionCountyTabs
            self.commissionExpirationTabs = commissionExpirationTabs
            self.commissionNumberTabs = commissionNumberTabs
            self.commissionStateTabs = commissionStateTabs
            self.companyTabs = companyTabs
            self.dateSignedTabs = dateSignedTabs
            self.dateTabs = dateTabs
            self.declineTabs = declineTabs
            self.drawTabs = drawTabs
            self.emailAddressTabs = emailAddressTabs
            self.emailTabs = emailTabs
            self.envelopeIdTabs = envelopeIdTabs
            self.firstNameTabs = firstNameTabs
            self.formulaTabs = formulaTabs
            self.fullNameTabs = fullNameTabs
            self.initialHereTabs = initialHereTabs
            self.lastNameTabs = lastNameTabs
            self.listTabs = listTabs
            self.notarizeTabs = notarizeTabs
            self.notarySealTabs = notarySealTabs
            self.noteTabs = noteTabs
            self.numberTabs = numberTabs
            self.numericalTabs = numericalTabs
            self.phoneNumberTabs = phoneNumberTabs
            self.polyLineOverlayTabs = polyLineOverlayTabs
            self.prefillTabs = prefillTabs
            self.radioGroupTabs = radioGroupTabs
            self.signerAttachmentTabs = signerAttachmentTabs
            self.signHereTabs = signHereTabs
            self.smartSectionTabs = smartSectionTabs
            self.ssnTabs = ssnTabs
            self.tabGroups = tabGroups
            self.textTabs = textTabs
            self.titleTabs = titleTabs
            self.viewTabs = viewTabs
            self.zipTabs = zipTabs
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Tabs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("approveTabs")
        public var approveTabs: [Docusign.Esignature.Approve]?
        @Named("checkboxTabs")
        public var checkboxTabs: [Docusign.Esignature.Checkbox]?
        @Named("commentThreadTabs")
        public var commentThreadTabs: [Docusign.Esignature.CommentThread]?
        @Named("commissionCountyTabs")
        public var commissionCountyTabs: [Docusign.Esignature.CommissionCounty]?
        @Named("commissionExpirationTabs")
        public var commissionExpirationTabs: [Docusign.Esignature.CommissionExpiration]?
        @Named("commissionNumberTabs")
        public var commissionNumberTabs: [Docusign.Esignature.CommissionNumber]?
        @Named("commissionStateTabs")
        public var commissionStateTabs: [Docusign.Esignature.CommissionState]?
        @Named("companyTabs")
        public var companyTabs: [Docusign.Esignature.Company]?
        @Named("dateSignedTabs")
        public var dateSignedTabs: [Docusign.Esignature.DateSigned]?
        @Named("dateTabs")
        public var dateTabs: [Docusign.Esignature.Date]?
        @Named("declineTabs")
        public var declineTabs: [Docusign.Esignature.Decline]?
        @Named("drawTabs")
        public var drawTabs: [Docusign.Esignature.Draw]?
        @Named("emailAddressTabs")
        public var emailAddressTabs: [Docusign.Esignature.EmailAddress]?
        @Named("emailTabs")
        public var emailTabs: [Docusign.Esignature.Email]?
        @Named("envelopeIdTabs")
        public var envelopeIdTabs: [Docusign.Esignature.EnvelopeId]?
        @Named("firstNameTabs")
        public var firstNameTabs: [Docusign.Esignature.FirstName]?
        @Named("formulaTabs")
        public var formulaTabs: [Docusign.Esignature.FormulaTab]?
        @Named("fullNameTabs")
        public var fullNameTabs: [Docusign.Esignature.FullName]?
        @Named("initialHereTabs")
        public var initialHereTabs: [Docusign.Esignature.InitialHere]?
        @Named("lastNameTabs")
        public var lastNameTabs: [Docusign.Esignature.LastName]?
        @Named("listTabs")
        public var listTabs: [Docusign.Esignature.List]?
        @Named("notarizeTabs")
        public var notarizeTabs: [Docusign.Esignature.Notarize]?
        @Named("notarySealTabs")
        public var notarySealTabs: [Docusign.Esignature.NotarySeal]?
        @Named("noteTabs")
        public var noteTabs: [Docusign.Esignature.Note]?
        @Named("numberTabs")
        public var numberTabs: [Docusign.Esignature.Number]?
        @Named("numericalTabs")
        public var numericalTabs: [Docusign.Esignature.Numerical]?
        @Named("phoneNumberTabs")
        public var phoneNumberTabs: [Docusign.Esignature.PhoneNumber]?
        @Named("polyLineOverlayTabs")
        public var polyLineOverlayTabs: [Docusign.Esignature.PolyLineOverlay]?
        @Named("prefillTabs")
        public var prefillTabs: Docusign.Esignature.PrefillTabs?
        @Named("radioGroupTabs")
        public var radioGroupTabs: [Docusign.Esignature.RadioGroup]?
        @Named("signerAttachmentTabs")
        public var signerAttachmentTabs: [Docusign.Esignature.SignerAttachment]?
        @Named("signHereTabs")
        public var signHereTabs: [Docusign.Esignature.SignHere]?
        @Named("smartSectionTabs")
        public var smartSectionTabs: [Docusign.Esignature.SmartSection]?
        @Named("ssnTabs")
        public var ssnTabs: [Docusign.Esignature.Ssn]?
        @Named("tabGroups")
        public var tabGroups: [Docusign.Esignature.TabGroup]?
        @Named("textTabs")
        public var textTabs: [Docusign.Esignature.Text]?
        @Named("titleTabs")
        public var titleTabs: [Docusign.Esignature.Title]?
        @Named("viewTabs")
        public var viewTabs: [Docusign.Esignature.View]?
        @Named("zipTabs")
        public var zipTabs: [Docusign.Esignature.Zip]?

        public init(
            approveTabs: [Docusign.Esignature.Approve]? = nil,
            checkboxTabs: [Docusign.Esignature.Checkbox]? = nil,
            commentThreadTabs: [Docusign.Esignature.CommentThread]? = nil,
            commissionCountyTabs: [Docusign.Esignature.CommissionCounty]? = nil,
            commissionExpirationTabs: [Docusign.Esignature.CommissionExpiration]? = nil,
            commissionNumberTabs: [Docusign.Esignature.CommissionNumber]? = nil,
            commissionStateTabs: [Docusign.Esignature.CommissionState]? = nil,
            companyTabs: [Docusign.Esignature.Company]? = nil,
            dateSignedTabs: [Docusign.Esignature.DateSigned]? = nil,
            dateTabs: [Docusign.Esignature.Date]? = nil,
            declineTabs: [Docusign.Esignature.Decline]? = nil,
            drawTabs: [Docusign.Esignature.Draw]? = nil,
            emailAddressTabs: [Docusign.Esignature.EmailAddress]? = nil,
            emailTabs: [Docusign.Esignature.Email]? = nil,
            envelopeIdTabs: [Docusign.Esignature.EnvelopeId]? = nil,
            firstNameTabs: [Docusign.Esignature.FirstName]? = nil,
            formulaTabs: [Docusign.Esignature.FormulaTab]? = nil,
            fullNameTabs: [Docusign.Esignature.FullName]? = nil,
            initialHereTabs: [Docusign.Esignature.InitialHere]? = nil,
            lastNameTabs: [Docusign.Esignature.LastName]? = nil,
            listTabs: [Docusign.Esignature.List]? = nil,
            notarizeTabs: [Docusign.Esignature.Notarize]? = nil,
            notarySealTabs: [Docusign.Esignature.NotarySeal]? = nil,
            noteTabs: [Docusign.Esignature.Note]? = nil,
            numberTabs: [Docusign.Esignature.Number]? = nil,
            numericalTabs: [Docusign.Esignature.Numerical]? = nil,
            phoneNumberTabs: [Docusign.Esignature.PhoneNumber]? = nil,
            polyLineOverlayTabs: [Docusign.Esignature.PolyLineOverlay]? = nil,
            prefillTabs: Docusign.Esignature.PrefillTabs? = nil,
            radioGroupTabs: [Docusign.Esignature.RadioGroup]? = nil,
            signerAttachmentTabs: [Docusign.Esignature.SignerAttachment]? = nil,
            signHereTabs: [Docusign.Esignature.SignHere]? = nil,
            smartSectionTabs: [Docusign.Esignature.SmartSection]? = nil,
            ssnTabs: [Docusign.Esignature.Ssn]? = nil,
            tabGroups: [Docusign.Esignature.TabGroup]? = nil,
            textTabs: [Docusign.Esignature.Text]? = nil,
            titleTabs: [Docusign.Esignature.Title]? = nil,
            viewTabs: [Docusign.Esignature.View]? = nil,
            zipTabs: [Docusign.Esignature.Zip]? = nil
        ) {
            self.approveTabs = approveTabs
            self.checkboxTabs = checkboxTabs
            self.commentThreadTabs = commentThreadTabs
            self.commissionCountyTabs = commissionCountyTabs
            self.commissionExpirationTabs = commissionExpirationTabs
            self.commissionNumberTabs = commissionNumberTabs
            self.commissionStateTabs = commissionStateTabs
            self.companyTabs = companyTabs
            self.dateSignedTabs = dateSignedTabs
            self.dateTabs = dateTabs
            self.declineTabs = declineTabs
            self.drawTabs = drawTabs
            self.emailAddressTabs = emailAddressTabs
            self.emailTabs = emailTabs
            self.envelopeIdTabs = envelopeIdTabs
            self.firstNameTabs = firstNameTabs
            self.formulaTabs = formulaTabs
            self.fullNameTabs = fullNameTabs
            self.initialHereTabs = initialHereTabs
            self.lastNameTabs = lastNameTabs
            self.listTabs = listTabs
            self.notarizeTabs = notarizeTabs
            self.notarySealTabs = notarySealTabs
            self.noteTabs = noteTabs
            self.numberTabs = numberTabs
            self.numericalTabs = numericalTabs
            self.phoneNumberTabs = phoneNumberTabs
            self.polyLineOverlayTabs = polyLineOverlayTabs
            self.prefillTabs = prefillTabs
            self.radioGroupTabs = radioGroupTabs
            self.signerAttachmentTabs = signerAttachmentTabs
            self.signHereTabs = signHereTabs
            self.smartSectionTabs = smartSectionTabs
            self.ssnTabs = ssnTabs
            self.tabGroups = tabGroups
            self.textTabs = textTabs
            self.titleTabs = titleTabs
            self.viewTabs = viewTabs
            self.zipTabs = zipTabs
        }
    }
}
