public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChunkedUploadPart: Hashable, Sendable, JSON.Coded {
        public var sequence: String?
        public var size: String?

        public init(sequence: String? = nil, size: String? = nil) {
            self.sequence = sequence
            self.size = size
        }
    }
}
