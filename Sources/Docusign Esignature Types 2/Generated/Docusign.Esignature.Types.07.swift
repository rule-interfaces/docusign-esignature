import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopeAttachmentsResult: Hashable, Sendable, JSON.Coded {
        public var attachments: [Docusign.Esignature.EnvelopeAttachment]?

        public init(attachments: [Docusign.Esignature.EnvelopeAttachment]? = nil) {
            self.attachments = attachments
        }
    }
}

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldsEnvelope: Hashable, Sendable, JSON.Coded {
        @Named("listCustomFields")
        public var listCustomFields: [Docusign.Esignature.ListCustomField]?
        @Named("textCustomFields")
        public var textCustomFields: [Docusign.Esignature.TextCustomField]?

        public init(listCustomFields: [Docusign.Esignature.ListCustomField]? = nil, textCustomFields: [Docusign.Esignature.TextCustomField]? = nil) {
            self.listCustomFields = listCustomFields
            self.textCustomFields = textCustomFields
        }
    }
}
