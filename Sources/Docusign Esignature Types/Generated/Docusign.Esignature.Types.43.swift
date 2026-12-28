import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowStep: Hashable, Sendable, JSON.Coded {
        public var action: String?
        @Named("completedDate")
        public var completedDate: String?
        @Named("delayedRouting")
        public var delayedRouting: Docusign.Esignature.DelayedRouting?
        @Named("itemId")
        public var itemId: String?
        @Named("recipientRouting")
        public var recipientRouting: Docusign.Esignature.RecipientRouting?
        public var status: String?
        @Named("triggeredDate")
        public var triggeredDate: String?
        @Named("triggerOnItem")
        public var triggerOnItem: String?
        @Named("workflowStepId")
        public var workflowStepId: String?

        public init(
            action: String? = nil,
            completedDate: String? = nil,
            delayedRouting: Docusign.Esignature.DelayedRouting? = nil,
            itemId: String? = nil,
            recipientRouting: Docusign.Esignature.RecipientRouting? = nil,
            status: String? = nil,
            triggeredDate: String? = nil,
            triggerOnItem: String? = nil,
            workflowStepId: String? = nil
        ) {
            self.action = action
            self.completedDate = completedDate
            self.delayedRouting = delayedRouting
            self.itemId = itemId
            self.recipientRouting = recipientRouting
            self.status = status
            self.triggeredDate = triggeredDate
            self.triggerOnItem = triggerOnItem
            self.workflowStepId = workflowStepId
        }
    }
}
