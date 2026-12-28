public import Byte
import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts1.Accounts.Envelopes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attachments: Attachments.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, envelopeId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeAttachmentsResult
            func update(
                accountId: String,
                envelopeId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.Request.UpdateAccountIdEnvelopeIdRequest
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeAttachmentsResult
            func delete(
                accountId: String,
                envelopeId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.Request.Delete
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeAttachmentsResult
            func get(accountId: String, envelopeId: String, attachmentId: String) async throws(Docusign.Esignature.Failure) -> [Byte]
            func update(
                accountId: String,
                envelopeId: String,
                attachmentId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.Request.UpdateAccountIdEnvelopeIdAttachmentId
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeAttachmentsResult
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Attachments: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "attachments"
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.UpdateAccountIdEnvelopeIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("restapi/v2.1/accounts/{}/envelopes/transfer_rules/{}")
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "attachments"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.Request.UpdateAccountIdEnvelopeIdRequest.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("restapi/v2.1/accounts/{}/envelopes/transfer_rules/{}")
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "attachments"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.Request.Delete.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "attachments"
        \.attachmentId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Docusign.Esignature.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Docusign.Esignature.Failure.refusal)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.UpdateAccountIdEnvelopeIdAttachmentId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "attachments"
        \.attachmentId
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.Request.UpdateAccountIdEnvelopeIdAttachmentId.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Attachments {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdEnvelopeIdRequest: Hashable, Sendable, JSON.Coded {
        public var attachments: [Docusign.Esignature.Attachment]?

        public init(attachments: [Docusign.Esignature.Attachment]? = nil) {
            self.attachments = attachments
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var attachments: [Docusign.Esignature.Attachment]?

        public init(attachments: [Docusign.Esignature.Attachment]? = nil) {
            self.attachments = attachments
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdEnvelopeIdAttachmentId: Hashable, Sendable, JSON.Coded {
        @Named("accessControl")
        public var accessControl: String?
        @Named("attachmentId")
        public var attachmentId: String?
        @Named("attachmentType")
        public var attachmentType: String?
        public var data: String?
        public var label: String?
        public var name: String?
        @Named("remoteUrl")
        public var remoteUrl: String?

        public init(
            accessControl: String? = nil,
            attachmentId: String? = nil,
            attachmentType: String? = nil,
            data: String? = nil,
            label: String? = nil,
            name: String? = nil,
            remoteUrl: String? = nil
        ) {
            self.accessControl = accessControl
            self.attachmentId = attachmentId
            self.attachmentType = attachmentType
            self.data = data
            self.label = label
            self.name = name
            self.remoteUrl = remoteUrl
        }
    }
}
