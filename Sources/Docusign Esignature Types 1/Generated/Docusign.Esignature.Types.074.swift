public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountSealProviders: Hashable, Sendable, JSON.Coded {
        public var seals: [Docusign.Esignature.SealIdentifier]?

        public init(seals: [Docusign.Esignature.SealIdentifier]? = nil) {
            self.seals = seals
        }
    }
}
