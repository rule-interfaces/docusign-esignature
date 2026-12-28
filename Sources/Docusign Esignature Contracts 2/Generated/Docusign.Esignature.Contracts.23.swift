public import Byte
import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts2.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Signatures: Signatures.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: DocusignEsignatureContracts2.Accounts.Signatures.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountSignaturesInformation
            func create(
                accountId: String,
                _ query: DocusignEsignatureContracts2.Accounts.Signatures.Request.CreateQuery,
                _ request: DocusignEsignatureContracts2.Accounts.Signatures.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountSignaturesInformation
            func update(
                accountId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Signatures.Request.UpdateAccountIdRequest
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountSignaturesInformation
            func get(accountId: String, signatureId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountSignature
            func update(
                accountId: String,
                signatureId: String,
                _ query: DocusignEsignatureContracts2.Accounts.Signatures.Request.UpdateAccountIdSignatureIdQuery2,
                _ request: DocusignEsignatureContracts2.Accounts.Signatures.Request.UpdateAccountIdSignatureIdQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountSignature
            func delete(accountId: String, signatureId: String) async throws(Docusign.Esignature.Failure)
            func get(
                accountId: String,
                signatureId: String,
                imageType: String,
                _ query: DocusignEsignatureContracts2.Accounts.Signatures.Request.GetAccountIdSignatureIdImageTypeQuery
            ) async throws(Docusign.Esignature.Failure) -> [Byte]
            func update(
                accountId: String,
                signatureId: String,
                imageType: String,
                _ query: DocusignEsignatureContracts2.Accounts.Signatures.Request.UpdateAccountIdSignatureIdImageTypeQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountSignature
            func delete(accountId: String, signatureId: String, imageType: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountSignature
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Signatures: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Signatures.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "signatures"
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.Signatures.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Signatures.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "signatures"
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.Signatures.Request.CreateQuery.self)
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Signatures.Request.Create.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Signatures.UpdateAccountIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "signatures"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Signatures.Request.UpdateAccountIdRequest.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Signatures.GetAccountIdSignatureId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "signatures"
        \.signatureId
    }
}

extension DocusignEsignatureContracts2.Accounts.Signatures.UpdateAccountIdSignatureIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "signatures"
        \.signatureId
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.Signatures.Request.UpdateAccountIdSignatureIdQuery2.self)
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Signatures.Request.UpdateAccountIdSignatureIdQuery.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Signatures.DeleteAccountIdSignatureId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "signatures"
        \.signatureId
    }
}

extension DocusignEsignatureContracts2.Accounts.Signatures.GetAccountIdSignatureIdImageType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "signatures"
        \.signatureId
        \.imageType
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "image/gif"))
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.Signatures.Request.GetAccountIdSignatureIdImageTypeQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Docusign.Esignature.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "image", subtype: "gif"), or: Docusign.Esignature.Failure.refusal)
    }
}

extension DocusignEsignatureContracts2.Accounts.Signatures.UpdateAccountIdSignatureIdImageType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "signatures"
        \.signatureId
        \.imageType
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.Signatures.Request.UpdateAccountIdSignatureIdImageTypeQuery.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Signatures.DeleteAccountIdSignatureIdImageType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "signatures"
        \.signatureId
        \.imageType
    }
}

extension DocusignEsignatureContracts2.Accounts.Signatures {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Signatures.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var stampFormat: String?
        public var stampName: String?
        public var stampType: String?

        public init(stampFormat: String? = nil, stampName: String? = nil, stampType: String? = nil) {
            self.stampFormat = stampFormat
            self.stampName = stampName
            self.stampType = stampType
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Signatures.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var decodeOnly: String?

        public init(decodeOnly: String? = nil) {
            self.decodeOnly = decodeOnly
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Signatures.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("accountSignatures")
        public var accountSignatures: [Docusign.Esignature.AccountSignature]?

        public init(accountSignatures: [Docusign.Esignature.AccountSignature]? = nil) {
            self.accountSignatures = accountSignatures
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Signatures.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdRequest: Hashable, Sendable, JSON.Coded {
        @Named("accountSignatures")
        public var accountSignatures: [Docusign.Esignature.AccountSignature]?

        public init(accountSignatures: [Docusign.Esignature.AccountSignature]? = nil) {
            self.accountSignatures = accountSignatures
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Signatures.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateAccountIdSignatureIdQuery2: Hashable, Sendable, Form.Coded {
        public var closeExistingSignature: String?

        public init(closeExistingSignature: String? = nil) {
            self.closeExistingSignature = closeExistingSignature
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Signatures.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdSignatureIdQuery: Hashable, Sendable, JSON.Coded {
        @Named("dateStampProperties")
        public var dateStampProperties: Docusign.Esignature.DateStampProperties?
        @Named("disallowUserResizeStamp")
        public var disallowUserResizeStamp: String?
        @Named("externalID")
        public var externalId: String?
        @Named("imageType")
        public var imageType: String?
        @Named("isDefault")
        public var isDefault: String?
        @Named("nrdsId")
        public var nrdsId: String?
        @Named("nrdsLastName")
        public var nrdsLastName: String?
        @Named("phoneticName")
        public var phoneticName: String?
        @Named("signatureFont")
        public var signatureFont: String?
        @Named("signatureGroups")
        public var signatureGroups: [Docusign.Esignature.SignatureGroupDef]?
        @Named("signatureId")
        public var signatureId: String?
        @Named("signatureInitials")
        public var signatureInitials: String?
        @Named("signatureName")
        public var signatureName: String?
        @Named("signatureType")
        public var signatureType: String?
        @Named("signatureUsers")
        public var signatureUsers: [Docusign.Esignature.SignatureUserDef]?
        @Named("stampFormat")
        public var stampFormat: String?
        @Named("stampSizeMM")
        public var stampSizeMm: String?

        public init(
            dateStampProperties: Docusign.Esignature.DateStampProperties? = nil,
            disallowUserResizeStamp: String? = nil,
            externalId: String? = nil,
            imageType: String? = nil,
            isDefault: String? = nil,
            nrdsId: String? = nil,
            nrdsLastName: String? = nil,
            phoneticName: String? = nil,
            signatureFont: String? = nil,
            signatureGroups: [Docusign.Esignature.SignatureGroupDef]? = nil,
            signatureId: String? = nil,
            signatureInitials: String? = nil,
            signatureName: String? = nil,
            signatureType: String? = nil,
            signatureUsers: [Docusign.Esignature.SignatureUserDef]? = nil,
            stampFormat: String? = nil,
            stampSizeMm: String? = nil
        ) {
            self.dateStampProperties = dateStampProperties
            self.disallowUserResizeStamp = disallowUserResizeStamp
            self.externalId = externalId
            self.imageType = imageType
            self.isDefault = isDefault
            self.nrdsId = nrdsId
            self.nrdsLastName = nrdsLastName
            self.phoneticName = phoneticName
            self.signatureFont = signatureFont
            self.signatureGroups = signatureGroups
            self.signatureId = signatureId
            self.signatureInitials = signatureInitials
            self.signatureName = signatureName
            self.signatureType = signatureType
            self.signatureUsers = signatureUsers
            self.stampFormat = stampFormat
            self.stampSizeMm = stampSizeMm
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Signatures.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdSignatureIdImageTypeQuery: Hashable, Sendable, Form.Coded {
        public var includeChrome: String?

        public init(includeChrome: String? = nil) {
            self.includeChrome = includeChrome
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Signatures.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateAccountIdSignatureIdImageTypeQuery: Hashable, Sendable, Form.Coded {
        public var transparentPng: String?

        public init(transparentPng: String? = nil) {
            self.transparentPng = transparentPng
        }
    }
}
