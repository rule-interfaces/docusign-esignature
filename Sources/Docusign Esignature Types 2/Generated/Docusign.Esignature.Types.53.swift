import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdCheckInformationInput: Hashable, Sendable, JSON.Coded {
        @Named("addressInformationInput")
        public var addressInformationInput: Docusign.Esignature.AddressInformationInput?
        @Named("dobInformationInput")
        public var dobInformationInput: Docusign.Esignature.DobInformationInput?
        @Named("ssn4InformationInput")
        public var ssn4InformationInput: Docusign.Esignature.Ssn4InformationInput?
        @Named("ssn9InformationInput")
        public var ssn9InformationInput: Docusign.Esignature.Ssn9InformationInput?

        public init(
            addressInformationInput: Docusign.Esignature.AddressInformationInput? = nil,
            dobInformationInput: Docusign.Esignature.DobInformationInput? = nil,
            ssn4InformationInput: Docusign.Esignature.Ssn4InformationInput? = nil,
            ssn9InformationInput: Docusign.Esignature.Ssn9InformationInput? = nil
        ) {
            self.addressInformationInput = addressInformationInput
            self.dobInformationInput = dobInformationInput
            self.ssn4InformationInput = ssn4InformationInput
            self.ssn9InformationInput = ssn9InformationInput
        }
    }
}
