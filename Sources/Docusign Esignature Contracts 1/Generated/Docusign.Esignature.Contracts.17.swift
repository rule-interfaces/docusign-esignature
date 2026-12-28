import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts1.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ChunkedUploads: ChunkedUploads.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: DocusignEsignatureContracts1.Accounts.ChunkedUploads.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ChunkedUploadResponse
            func get(
                accountId: String,
                chunkedUploadId: String,
                _ query: DocusignEsignatureContracts1.Accounts.ChunkedUploads.Request.GetQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ChunkedUploadResponse
            func update(
                accountId: String,
                chunkedUploadId: String,
                _ query: DocusignEsignatureContracts1.Accounts.ChunkedUploads.Request.UpdateAccountIdChunkedUploadIdQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ChunkedUploadResponse
            func delete(accountId: String, chunkedUploadId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ChunkedUploadResponse
            func update(
                accountId: String,
                chunkedUploadId: String,
                chunkedUploadPartSeq: String,
                _ request: DocusignEsignatureContracts1.Accounts.ChunkedUploads.Request.UpdateAccountIdChunkedUploadIdChunkedUploadPartSeq
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ChunkedUploadResponse
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.ChunkedUploads: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.ChunkedUploads.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "chunked_uploads"
        HTTP.Body.multipart(DocusignEsignatureContracts1.Accounts.ChunkedUploads.Request.Create.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.ChunkedUploads.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "chunked_uploads"
        \.chunkedUploadId
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.ChunkedUploads.Request.GetQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.ChunkedUploads.UpdateAccountIdChunkedUploadIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "chunked_uploads"
        \.chunkedUploadId
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.ChunkedUploads.Request.UpdateAccountIdChunkedUploadIdQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.ChunkedUploads.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "chunked_uploads"
        \.chunkedUploadId
    }
}

extension DocusignEsignatureContracts1.Accounts.ChunkedUploads.UpdateAccountIdChunkedUploadIdChunkedUploadPartSeq: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "chunked_uploads"
        \.chunkedUploadId
        \.chunkedUploadPartSeq
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.ChunkedUploads.Request.UpdateAccountIdChunkedUploadIdChunkedUploadPartSeq.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.ChunkedUploads {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.ChunkedUploads.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var chunkedUploadId: String?
        public var data: String?

        public init(chunkedUploadId: String? = nil, data: String? = nil) {
            self.chunkedUploadId = chunkedUploadId
            self.data = data
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.ChunkedUploads.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.ChunkedUploads.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateAccountIdChunkedUploadIdQuery: Hashable, Sendable, Form.Coded {
        public var action: String?

        public init(action: String? = nil) {
            self.action = action
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.ChunkedUploads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdChunkedUploadIdChunkedUploadPartSeq: Hashable, Sendable, JSON.Coded {
        @Named("chunkedUploadId")
        public var chunkedUploadId: String?
        public var data: String?

        public init(chunkedUploadId: String? = nil, data: String? = nil) {
            self.chunkedUploadId = chunkedUploadId
            self.data = data
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.ChunkedUploads.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(chunkedUploadId: values.chunkedUploadId, data: values.data)
    }

    public var values: Values { .init(chunkedUploadId: chunkedUploadId, data: data) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension DocusignEsignatureContracts1.Accounts.ChunkedUploads.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chunkedUploadId")
        public var chunkedUploadId: String?
        public var data: String?

        public init(chunkedUploadId: String? = nil, data: String? = nil) {
            self.chunkedUploadId = chunkedUploadId
            self.data = data
        }
    }
}
