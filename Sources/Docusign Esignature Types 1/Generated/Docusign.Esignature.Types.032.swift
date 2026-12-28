import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChunkedUploadResponse: Hashable, Sendable, JSON.Coded {
        public var checksum: String?
        @Named("chunkedUploadId")
        public var chunkedUploadId: String?
        @Named("chunkedUploadParts")
        public var chunkedUploadParts: [Docusign.Esignature.ChunkedUploadPart]?
        @Named("chunkedUploadUri")
        public var chunkedUploadUri: String?
        public var committed: String?
        @Named("expirationDateTime")
        public var expirationDateTime: String?
        @Named("maxChunkedUploadParts")
        public var maxChunkedUploadParts: String?
        @Named("maxTotalSize")
        public var maxTotalSize: String?
        @Named("totalSize")
        public var totalSize: String?

        public init(
            checksum: String? = nil,
            chunkedUploadId: String? = nil,
            chunkedUploadParts: [Docusign.Esignature.ChunkedUploadPart]? = nil,
            chunkedUploadUri: String? = nil,
            committed: String? = nil,
            expirationDateTime: String? = nil,
            maxChunkedUploadParts: String? = nil,
            maxTotalSize: String? = nil,
            totalSize: String? = nil
        ) {
            self.checksum = checksum
            self.chunkedUploadId = chunkedUploadId
            self.chunkedUploadParts = chunkedUploadParts
            self.chunkedUploadUri = chunkedUploadUri
            self.committed = committed
            self.expirationDateTime = expirationDateTime
            self.maxChunkedUploadParts = maxChunkedUploadParts
            self.maxTotalSize = maxTotalSize
            self.totalSize = totalSize
        }
    }
}
