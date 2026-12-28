import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListItem: Hashable, Sendable, JSON.Coded {
        public var selected: String?
        @Named("selectedMetadata")
        public var selectedMetadata: Docusign.Esignature.PropertyMetadata?
        public var text: String?
        @Named("textMetadata")
        public var textMetadata: Docusign.Esignature.PropertyMetadata?
        public var value: String?
        @Named("valueMetadata")
        public var valueMetadata: Docusign.Esignature.PropertyMetadata?

        public init(
            selected: String? = nil,
            selectedMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            text: String? = nil,
            textMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            value: String? = nil,
            valueMetadata: Docusign.Esignature.PropertyMetadata? = nil
        ) {
            self.selected = selected
            self.selectedMetadata = selectedMetadata
            self.text = text
            self.textMetadata = textMetadata
            self.value = value
            self.valueMetadata = valueMetadata
        }
    }
}
