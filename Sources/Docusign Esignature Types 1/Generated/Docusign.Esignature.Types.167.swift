import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Page: Hashable, Sendable, JSON.Coded {
        public var dpi: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        public var height: String?
        @Named("imageBytes")
        public var imageBytes: String?
        @Named("mimeType")
        public var mimeType: String?
        @Named("pageId")
        public var pageId: String?
        public var sequence: String?
        public var width: String?

        public init(
            dpi: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            height: String? = nil,
            imageBytes: String? = nil,
            mimeType: String? = nil,
            pageId: String? = nil,
            sequence: String? = nil,
            width: String? = nil
        ) {
            self.dpi = dpi
            self.errorDetails = errorDetails
            self.height = height
            self.imageBytes = imageBytes
            self.mimeType = mimeType
            self.pageId = pageId
            self.sequence = sequence
            self.width = width
        }
    }
}
