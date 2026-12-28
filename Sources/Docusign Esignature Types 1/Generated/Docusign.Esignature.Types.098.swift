import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountSignaturesInformation: Hashable, Sendable, JSON.Coded {
        @Named("accountSignatures")
        public var accountSignatures: [Docusign.Esignature.AccountSignature]?

        public init(accountSignatures: [Docusign.Esignature.AccountSignature]? = nil) {
            self.accountSignatures = accountSignatures
        }
    }
}
