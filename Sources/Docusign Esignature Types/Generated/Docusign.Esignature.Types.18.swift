import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompositeTemplate: Hashable, Sendable, JSON.Coded {
        @Named("compositeTemplateId")
        public var compositeTemplateId: String?
        public var document: Docusign.Esignature.Document?
        @Named("inlineTemplates")
        public var inlineTemplates: [Docusign.Esignature.InlineTemplate]?
        @Named("pdfMetaDataTemplateSequence")
        public var pdfMetaDataTemplateSequence: String?
        @Named("serverTemplates")
        public var serverTemplates: [Docusign.Esignature.ServerTemplate]?

        @inline(never)
        public init(
            compositeTemplateId: String? = nil,
            document: Docusign.Esignature.Document? = nil,
            inlineTemplates: [Docusign.Esignature.InlineTemplate]? = nil,
            pdfMetaDataTemplateSequence: String? = nil,
            serverTemplates: [Docusign.Esignature.ServerTemplate]? = nil
        ) {
            self.compositeTemplateId = compositeTemplateId
            self.document = document
            self.inlineTemplates = inlineTemplates
            self.pdfMetaDataTemplateSequence = pdfMetaDataTemplateSequence
            self.serverTemplates = serverTemplates
        }
    }
}
