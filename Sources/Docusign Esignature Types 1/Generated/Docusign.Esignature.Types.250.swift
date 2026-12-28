import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DobInformationInput: Hashable, Sendable, JSON.Coded {
        @Named("dateOfBirth")
        public var dateOfBirth: String?
        @Named("displayLevelCode")
        public var displayLevelCode: String?
        @Named("receiveInResponse")
        public var receiveInResponse: String?

        public init(dateOfBirth: String? = nil, displayLevelCode: String? = nil, receiveInResponse: String? = nil) {
            self.dateOfBirth = dateOfBirth
            self.displayLevelCode = displayLevelCode
            self.receiveInResponse = receiveInResponse
        }
    }
}
