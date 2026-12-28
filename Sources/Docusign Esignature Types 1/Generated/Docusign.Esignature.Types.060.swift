import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reminders: Hashable, Sendable, JSON.Coded {
        @Named("maximumReminderCount")
        public var maximumReminderCount: String?
        @Named("reminderDelay")
        public var reminderDelay: String?
        @Named("reminderEnabled")
        public var reminderEnabled: String?
        @Named("reminderFrequency")
        public var reminderFrequency: String?
        @Named("smartReminderEnabled")
        public var smartReminderEnabled: String?

        public init(maximumReminderCount: String? = nil, reminderDelay: String? = nil, reminderEnabled: String? = nil, reminderFrequency: String? = nil, smartReminderEnabled: String? = nil) {
            self.maximumReminderCount = maximumReminderCount
            self.reminderDelay = reminderDelay
            self.reminderEnabled = reminderEnabled
            self.reminderFrequency = reminderFrequency
            self.smartReminderEnabled = smartReminderEnabled
        }
    }
}
