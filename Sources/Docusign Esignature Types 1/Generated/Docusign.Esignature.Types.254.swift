import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaletteSettings: Hashable, Sendable, JSON.Coded {
        public var annotations: Docusign.Esignature.PaletteItemSettings?
        public var custom: Docusign.Esignature.PaletteItemSettings?
        public var merge: Docusign.Esignature.PaletteItemSettings?
        public var notary: Docusign.Esignature.PaletteItemSettings?
        public var seals: Docusign.Esignature.PaletteItemSettings?
        @Named("smartContracts")
        public var smartContracts: Docusign.Esignature.PaletteItemSettings?
        @Named("smartSections")
        public var smartSections: Docusign.Esignature.PaletteItemSettings?

        public init(
            annotations: Docusign.Esignature.PaletteItemSettings? = nil,
            custom: Docusign.Esignature.PaletteItemSettings? = nil,
            merge: Docusign.Esignature.PaletteItemSettings? = nil,
            notary: Docusign.Esignature.PaletteItemSettings? = nil,
            seals: Docusign.Esignature.PaletteItemSettings? = nil,
            smartContracts: Docusign.Esignature.PaletteItemSettings? = nil,
            smartSections: Docusign.Esignature.PaletteItemSettings? = nil
        ) {
            self.annotations = annotations
            self.custom = custom
            self.merge = merge
            self.notary = notary
            self.seals = seals
            self.smartContracts = smartContracts
            self.smartSections = smartSections
        }
    }
}
