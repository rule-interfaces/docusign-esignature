import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Watermark: Hashable, Sendable, JSON.Coded {
        @Named("displayAngle")
        public var displayAngle: String?
        public var enabled: String?
        public var font: String?
        @Named("fontColor")
        public var fontColor: String?
        @Named("fontSize")
        public var fontSize: String?
        public var id: String?
        @Named("imageBase64")
        public var imageBase64: String?
        public var transparency: String?
        @Named("watermarkText")
        public var watermarkText: String?

        public init(
            displayAngle: String? = nil,
            enabled: String? = nil,
            font: String? = nil,
            fontColor: String? = nil,
            fontSize: String? = nil,
            id: String? = nil,
            imageBase64: String? = nil,
            transparency: String? = nil,
            watermarkText: String? = nil
        ) {
            self.displayAngle = displayAngle
            self.enabled = enabled
            self.font = font
            self.fontColor = fontColor
            self.fontSize = fontSize
            self.id = id
            self.imageBase64 = imageBase64
            self.transparency = transparency
            self.watermarkText = watermarkText
        }
    }
}
