public import Byte
import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3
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

extension DocusignEsignatureContracts3.Accounts.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Signatures: Signatures.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                userId: String,
                _ query: DocusignEsignatureContracts3.Accounts.Users.Signatures.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserSignaturesInformation
            func create(
                accountId: String,
                userId: String,
                _ request: DocusignEsignatureContracts3.Accounts.Users.Signatures.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserSignaturesInformation
            func update(
                accountId: String,
                userId: String,
                _ request: DocusignEsignatureContracts3.Accounts.Users.Signatures.Request.UpdateAccountIdUserIdRequest
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserSignaturesInformation
            func get(accountId: String, userId: String, signatureId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserSignature
            func update(
                accountId: String,
                userId: String,
                signatureId: String,
                _ query: DocusignEsignatureContracts3.Accounts.Users.Signatures.Request.UpdateAccountIdUserIdSignatureIdQuery2,
                _ request: DocusignEsignatureContracts3.Accounts.Users.Signatures.Request.UpdateAccountIdUserIdSignatureIdQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserSignature
            func delete(accountId: String, userId: String, signatureId: String) async throws(Docusign.Esignature.Failure)
            func get(
                accountId: String,
                userId: String,
                signatureId: String,
                imageType: String,
                _ query: DocusignEsignatureContracts3.Accounts.Users.Signatures.Request.GetAccountIdUserIdSignatureIdImageTypeQuery
            ) async throws(Docusign.Esignature.Failure) -> [Byte]
            func update(
                accountId: String,
                userId: String,
                signatureId: String,
                imageType: String,
                _ query: DocusignEsignatureContracts3.Accounts.Users.Signatures.Request.UpdateAccountIdUserIdSignatureIdImageTypeQuery,
                _ request: [Byte]
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserSignature
            func delete(accountId: String, userId: String, signatureId: String, imageType: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserSignature
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Signatures: HTTP.Interface {}

extension DocusignEsignatureContracts3.Accounts.Users.Signatures.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "signatures"
        HTTP.Query.form(DocusignEsignatureContracts3.Accounts.Users.Signatures.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Signatures.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "signatures"
        HTTP.Body.json(DocusignEsignatureContracts3.Accounts.Users.Signatures.Request.Create.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Signatures.UpdateAccountIdUserIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "signatures"
        HTTP.Body.json(DocusignEsignatureContracts3.Accounts.Users.Signatures.Request.UpdateAccountIdUserIdRequest.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Signatures.GetAccountIdUserIdSignatureId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "signatures"
        \.signatureId
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Signatures.UpdateAccountIdUserIdSignatureIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "signatures"
        \.signatureId
        HTTP.Query.form(DocusignEsignatureContracts3.Accounts.Users.Signatures.Request.UpdateAccountIdUserIdSignatureIdQuery2.self)
        HTTP.Body.json(DocusignEsignatureContracts3.Accounts.Users.Signatures.Request.UpdateAccountIdUserIdSignatureIdQuery.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Signatures.DeleteAccountIdUserIdSignatureId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "signatures"
        \.signatureId
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Signatures.GetAccountIdUserIdSignatureIdImageType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "signatures"
        \.signatureId
        \.imageType
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "image/gif"))
        HTTP.Query.form(DocusignEsignatureContracts3.Accounts.Users.Signatures.Request.GetAccountIdUserIdSignatureIdImageTypeQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Docusign.Esignature.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "image", subtype: "gif"), or: Docusign.Esignature.Failure.refusal)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Signatures.UpdateAccountIdUserIdSignatureIdImageType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "signatures"
        \.signatureId
        \.imageType
        HTTP.Query.form(DocusignEsignatureContracts3.Accounts.Users.Signatures.Request.UpdateAccountIdUserIdSignatureIdImageTypeQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets(type: "image", subtype: "gif"))
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Signatures.DeleteAccountIdUserIdSignatureIdImageType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "signatures"
        \.signatureId
        \.imageType
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Signatures {
    public enum Request {}
}

extension DocusignEsignatureContracts3.Accounts.Users.Signatures.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var stampType: String?

        public init(stampType: String? = nil) {
            self.stampType = stampType
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Signatures.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("userSignatures")
        public var userSignatures: [Docusign.Esignature.UserSignature]?

        public init(userSignatures: [Docusign.Esignature.UserSignature]? = nil) {
            self.userSignatures = userSignatures
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Signatures.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdUserIdRequest: Hashable, Sendable, JSON.Coded {
        @Named("userSignatures")
        public var userSignatures: [Docusign.Esignature.UserSignature]?

        public init(userSignatures: [Docusign.Esignature.UserSignature]? = nil) {
            self.userSignatures = userSignatures
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Signatures.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateAccountIdUserIdSignatureIdQuery2: Hashable, Sendable, Form.Coded {
        public var closeExistingSignature: String?

        public init(closeExistingSignature: String? = nil) {
            self.closeExistingSignature = closeExistingSignature
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Signatures.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdUserIdSignatureIdQuery: Hashable, Sendable, JSON.Coded {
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
        @Named("signatureId")
        public var signatureId: String?
        @Named("signatureInitials")
        public var signatureInitials: String?
        @Named("signatureName")
        public var signatureName: String?
        @Named("signatureType")
        public var signatureType: String?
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
            signatureId: String? = nil,
            signatureInitials: String? = nil,
            signatureName: String? = nil,
            signatureType: String? = nil,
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
            self.signatureId = signatureId
            self.signatureInitials = signatureInitials
            self.signatureName = signatureName
            self.signatureType = signatureType
            self.stampFormat = stampFormat
            self.stampSizeMm = stampSizeMm
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Signatures.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdUserIdSignatureIdImageTypeQuery: Hashable, Sendable, Form.Coded {
        public var includeChrome: String?

        public init(includeChrome: String? = nil) {
            self.includeChrome = includeChrome
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Signatures.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateAccountIdUserIdSignatureIdImageTypeQuery: Hashable, Sendable, Form.Coded {
        public var transparentPng: String?

        public init(transparentPng: String? = nil) {
            self.transparentPng = transparentPng
        }
    }
}
