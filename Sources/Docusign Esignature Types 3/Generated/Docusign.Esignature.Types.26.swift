import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserSignaturesInformation: Hashable, Sendable, JSON.Coded {
        @Named("userSignatures")
        public var userSignatures: [Docusign.Esignature.UserSignature]?

        public init(userSignatures: [Docusign.Esignature.UserSignature]? = nil) {
            self.userSignatures = userSignatures
        }
    }
}
