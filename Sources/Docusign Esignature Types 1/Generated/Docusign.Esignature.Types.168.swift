import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedObjectDetails: Hashable, Sendable, JSON.Coded {
        @Named("recordId")
        public var recordId: String?

        public init(recordId: String? = nil) {
            self.recordId = recordId
        }
    }
}
