import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SealIdentifier: Hashable, Sendable, JSON.Coded {
        @Named("sealDisplayName")
        public var sealDisplayName: String?
        @Named("sealName")
        public var sealName: String?

        public init(sealDisplayName: String? = nil, sealName: String? = nil) {
            self.sealDisplayName = sealDisplayName
            self.sealName = sealName
        }
    }
}
