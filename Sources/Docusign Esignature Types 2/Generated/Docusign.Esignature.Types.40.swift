public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopesSharesResponse: Hashable, Sendable, JSON.Coded {
        public var shares: [Docusign.Esignature.EnvelopesShareResponse]?

        public init(shares: [Docusign.Esignature.EnvelopesShareResponse]? = nil) {
            self.shares = shares
        }
    }
}
