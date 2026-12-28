import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_2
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

extension DocusignEsignatureContracts1.Accounts.Envelopes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TransferRules: TransferRules.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeTransferRuleInformation
            func create(
                accountId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeTransferRuleInformation
            func update(
                accountId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.Request.UpdateAccountIdRequest
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeTransferRuleInformation
            func update(
                accountId: String,
                envelopeTransferRuleId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.Request.UpdateAccountIdEnvelopeTransferRuleId
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeTransferRule
            func delete(accountId: String, envelopeTransferRuleId: String) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes/transfer_rules"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes/transfer_rules"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.Request.Create.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.UpdateAccountIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes/transfer_rules"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.Request.UpdateAccountIdRequest.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.UpdateAccountIdEnvelopeTransferRuleId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes/transfer_rules"
        \.envelopeTransferRuleId
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.Request.UpdateAccountIdEnvelopeTransferRuleId.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes/transfer_rules"
        \.envelopeTransferRuleId
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var count: String?
        public var startPosition: String?

        public init(count: String? = nil, startPosition: String? = nil) {
            self.count = count
            self.startPosition = startPosition
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("carbonCopyOriginalOwner")
        public var carbonCopyOriginalOwner: String?
        public var enabled: String?
        @Named("envelopeTransferRuleId")
        public var envelopeTransferRuleId: String?
        @Named("eventType")
        public var eventType: String?
        @Named("fromGroups")
        public var fromGroups: [Docusign.Esignature.Group]?
        @Named("fromUsers")
        public var fromUsers: [Docusign.Esignature.UserInformation]?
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
            fromGroups: [Docusign.Esignature.Group]? = nil,
            fromUsers: [Docusign.Esignature.UserInformation]? = nil,
            modifiedDate: String? = nil,
            modifiedUser: Docusign.Esignature.UserInformation? = nil,
            toFolder: Docusign.Esignature.Folder? = nil,
            toUser: Docusign.Esignature.UserInformation? = nil
        ) {
            self.carbonCopyOriginalOwner = carbonCopyOriginalOwner
            self.enabled = enabled
            self.envelopeTransferRuleId = envelopeTransferRuleId
            self.eventType = eventType
            self.fromGroups = fromGroups
            self.fromUsers = fromUsers
            self.modifiedDate = modifiedDate
            self.modifiedUser = modifiedUser
            self.toFolder = toFolder
            self.toUser = toUser
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdRequest: Hashable, Sendable, JSON.Coded {
        @Named("endPosition")
        public var endPosition: String?
        @Named("envelopeTransferRules")
        public var envelopeTransferRules: [Docusign.Esignature.EnvelopeTransferRule]?
        @Named("nextUri")
        public var nextUri: String?
        @Named("previousUri")
        public var previousUri: String?
        @Named("resultSetSize")
        public var resultSetSize: String?
        @Named("startPosition")
        public var startPosition: String?
        @Named("totalSetSize")
        public var totalSetSize: String?

        public init(
            endPosition: String? = nil,
            envelopeTransferRules: [Docusign.Esignature.EnvelopeTransferRule]? = nil,
            nextUri: String? = nil,
            previousUri: String? = nil,
            resultSetSize: String? = nil,
            startPosition: String? = nil,
            totalSetSize: String? = nil
        ) {
            self.endPosition = endPosition
            self.envelopeTransferRules = envelopeTransferRules
            self.nextUri = nextUri
            self.previousUri = previousUri
            self.resultSetSize = resultSetSize
            self.startPosition = startPosition
            self.totalSetSize = totalSetSize
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdEnvelopeTransferRuleId: Hashable, Sendable, JSON.Coded {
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
