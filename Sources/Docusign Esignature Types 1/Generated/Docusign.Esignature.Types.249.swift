import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressInformationInput: Hashable, Sendable, JSON.Coded {
        @Named("addressInformation")
        public var addressInformation: Docusign.Esignature.AddressInformation?
        @Named("displayLevelCode")
        public var displayLevelCode: String?
        @Named("receiveInResponse")
        public var receiveInResponse: String?

        public init(addressInformation: Docusign.Esignature.AddressInformation? = nil, displayLevelCode: String? = nil, receiveInResponse: String? = nil) {
            self.addressInformation = addressInformation
            self.displayLevelCode = displayLevelCode
            self.receiveInResponse = receiveInResponse
        }
    }
}
