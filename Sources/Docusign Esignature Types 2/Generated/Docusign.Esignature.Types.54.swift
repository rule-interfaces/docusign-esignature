import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopeViewTaggerSettings: Hashable, Sendable, JSON.Coded {
        @Named("paletteDefault")
        public var paletteDefault: String?
        @Named("paletteSections")
        public var paletteSections: String?
        @Named("paletteSettings")
        public var paletteSettings: Docusign.Esignature.PaletteSettings?

        public init(paletteDefault: String? = nil, paletteSections: String? = nil, paletteSettings: Docusign.Esignature.PaletteSettings? = nil) {
            self.paletteDefault = paletteDefault
            self.paletteSections = paletteSections
            self.paletteSettings = paletteSettings
        }
    }
}
