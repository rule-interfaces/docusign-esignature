import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Workflow: Hashable, Sendable, JSON.Coded {
        @Named("currentWorkflowStepId")
        public var currentWorkflowStepId: String?
        @Named("resumeDate")
        public var resumeDate: String?
        @Named("scheduledSending")
        public var scheduledSending: Docusign.Esignature.ScheduledSending?
        @Named("workflowStatus")
        public var workflowStatus: String?
        @Named("workflowSteps")
        public var workflowSteps: [Docusign.Esignature.WorkflowStep]?

        public init(
            currentWorkflowStepId: String? = nil,
            resumeDate: String? = nil,
            scheduledSending: Docusign.Esignature.ScheduledSending? = nil,
            workflowStatus: String? = nil,
            workflowSteps: [Docusign.Esignature.WorkflowStep]? = nil
        ) {
            self.currentWorkflowStepId = currentWorkflowStepId
            self.resumeDate = resumeDate
            self.scheduledSending = scheduledSending
            self.workflowStatus = workflowStatus
            self.workflowSteps = workflowSteps
        }
    }
}
