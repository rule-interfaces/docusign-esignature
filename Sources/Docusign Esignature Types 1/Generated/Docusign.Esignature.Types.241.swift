import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedData: Hashable, Sendable, JSON.Coded {
        @Named("propertyName")
        public var propertyName: String?
        @Named("supportedOperation")
        public var supportedOperation: String?
        @Named("supportedUri")
        public var supportedUri: String?
        @Named("typeName")
        public var typeName: String?
        @Named("typeSystemNamespace")
        public var typeSystemNamespace: String?

        public init(propertyName: String? = nil, supportedOperation: String? = nil, supportedUri: String? = nil, typeName: String? = nil, typeSystemNamespace: String? = nil) {
            self.propertyName = propertyName
            self.supportedOperation = supportedOperation
            self.supportedUri = supportedUri
            self.typeName = typeName
            self.typeSystemNamespace = typeSystemNamespace
        }
    }
}
