import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ssn9InformationInput: Hashable, Sendable, JSON.Coded {
        @Named("displayLevelCode")
        public var displayLevelCode: String?
        public var ssn9: String?

        public init(displayLevelCode: String? = nil, ssn9: String? = nil) {
            self.displayLevelCode = displayLevelCode
            self.ssn9 = ssn9
        }
    }
}
