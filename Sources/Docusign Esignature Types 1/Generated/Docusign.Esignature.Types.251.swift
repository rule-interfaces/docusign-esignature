import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ssn4InformationInput: Hashable, Sendable, JSON.Coded {
        @Named("displayLevelCode")
        public var displayLevelCode: String?
        @Named("receiveInResponse")
        public var receiveInResponse: String?
        public var ssn4: String?

        public init(displayLevelCode: String? = nil, receiveInResponse: String? = nil, ssn4: String? = nil) {
            self.displayLevelCode = displayLevelCode
            self.receiveInResponse = receiveInResponse
            self.ssn4 = ssn4
        }
    }
}
