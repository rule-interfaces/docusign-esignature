import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtensionData: Hashable, Sendable, JSON.Coded {
        @Named("actionContract")
        public var actionContract: String?
        @Named("actionInputKey")
        public var actionInputKey: String?
        @Named("actionName")
        public var actionName: String?
        @Named("applicationId")
        public var applicationId: String?
        @Named("applicationName")
        public var applicationName: String?
        @Named("connectedFieldsData")
        public var connectedFieldsData: Docusign.Esignature.ConnectedData?
        @Named("connectionInstances")
        public var connectionInstances: [Docusign.Esignature.ConnectionInstance]?
        @Named("extensionContract")
        public var extensionContract: String?
        @Named("extensionGroupId")
        public var extensionGroupId: String?
        @Named("extensionName")
        public var extensionName: String?
        @Named("extensionPolicy")
        public var extensionPolicy: String?
        @Named("publisherName")
        public var publisherName: String?
        @Named("requiredForExtension")
        public var requiredForExtension: String?

        public init(
            actionContract: String? = nil,
            actionInputKey: String? = nil,
            actionName: String? = nil,
            applicationId: String? = nil,
            applicationName: String? = nil,
            connectedFieldsData: Docusign.Esignature.ConnectedData? = nil,
            connectionInstances: [Docusign.Esignature.ConnectionInstance]? = nil,
            extensionContract: String? = nil,
            extensionGroupId: String? = nil,
            extensionName: String? = nil,
            extensionPolicy: String? = nil,
            publisherName: String? = nil,
            requiredForExtension: String? = nil
        ) {
            self.actionContract = actionContract
            self.actionInputKey = actionInputKey
            self.actionName = actionName
            self.applicationId = applicationId
            self.applicationName = applicationName
            self.connectedFieldsData = connectedFieldsData
            self.connectionInstances = connectionInstances
            self.extensionContract = extensionContract
            self.extensionGroupId = extensionGroupId
            self.extensionName = extensionName
            self.extensionPolicy = extensionPolicy
            self.publisherName = publisherName
            self.requiredForExtension = requiredForExtension
        }
    }
}
