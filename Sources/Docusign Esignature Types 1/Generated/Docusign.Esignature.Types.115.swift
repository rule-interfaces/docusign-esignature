import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudStorageProviders: Hashable, Sendable, JSON.Coded {
        @Named("storageProviders")
        public var storageProviders: [Docusign.Esignature.CloudStorageProvider]?

        public init(storageProviders: [Docusign.Esignature.CloudStorageProvider]? = nil) {
            self.storageProviders = storageProviders
        }
    }
}
