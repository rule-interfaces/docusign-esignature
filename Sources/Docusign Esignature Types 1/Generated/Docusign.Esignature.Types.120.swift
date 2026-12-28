import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalePolicy: Hashable, Sendable, JSON.Coded {
        @Named("addressFormat")
        public var addressFormat: String?
        @Named("addressFormatMetadata")
        public var addressFormatMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("allowRegion")
        public var allowRegion: String?
        @Named("calendarType")
        public var calendarType: String?
        @Named("calendarTypeMetadata")
        public var calendarTypeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("cultureName")
        public var cultureName: String?
        @Named("cultureNameMetadata")
        public var cultureNameMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("currencyCode")
        public var currencyCode: String?
        @Named("currencyCodeMetadata")
        public var currencyCodeMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("currencyNegativeFormat")
        public var currencyNegativeFormat: String?
        @Named("currencyNegativeFormatMetadata")
        public var currencyNegativeFormatMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("currencyPositiveFormat")
        public var currencyPositiveFormat: String?
        @Named("currencyPositiveFormatMetadata")
        public var currencyPositiveFormatMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("customDateFormat")
        public var customDateFormat: String?
        @Named("customSignDateFormat")
        public var customSignDateFormat: String?
        @Named("customSignTimeFormat")
        public var customSignTimeFormat: String?
        @Named("customTimeFormat")
        public var customTimeFormat: String?
        @Named("dateFormat")
        public var dateFormat: String?
        @Named("dateFormatMetadata")
        public var dateFormatMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("effectiveAddressFormat")
        public var effectiveAddressFormat: String?
        @Named("effectiveCalendarType")
        public var effectiveCalendarType: String?
        @Named("effectiveCurrencyCode")
        public var effectiveCurrencyCode: String?
        @Named("effectiveCurrencyNegativeFormat")
        public var effectiveCurrencyNegativeFormat: String?
        @Named("effectiveCurrencyPositiveFormat")
        public var effectiveCurrencyPositiveFormat: String?
        @Named("effectiveCustomDateFormat")
        public var effectiveCustomDateFormat: String?
        @Named("effectiveCustomTimeFormat")
        public var effectiveCustomTimeFormat: String?
        @Named("effectiveDateFormat")
        public var effectiveDateFormat: String?
        @Named("effectiveInitialFormat")
        public var effectiveInitialFormat: String?
        @Named("effectiveNameFormat")
        public var effectiveNameFormat: String?
        @Named("effectiveTimeFormat")
        public var effectiveTimeFormat: String?
        @Named("effectiveTimeZone")
        public var effectiveTimeZone: String?
        @Named("initialFormat")
        public var initialFormat: String?
        @Named("initialFormatMetadata")
        public var initialFormatMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("nameFormat")
        public var nameFormat: String?
        @Named("nameFormatMetadata")
        public var nameFormatMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("signDateFormat")
        public var signDateFormat: String?
        @Named("signDateFormatMetadata")
        public var signDateFormatMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("signTimeFormat")
        public var signTimeFormat: String?
        @Named("signTimeFormatMetadata")
        public var signTimeFormatMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("timeFormat")
        public var timeFormat: String?
        @Named("timeFormatMetadata")
        public var timeFormatMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("timeZone")
        public var timeZone: String?
        @Named("timeZoneMetadata")
        public var timeZoneMetadata: Docusign.Esignature.SettingsMetadata?

        @inline(never)
        public init(
            addressFormat: String? = nil,
            addressFormatMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            allowRegion: String? = nil,
            calendarType: String? = nil,
            calendarTypeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            cultureName: String? = nil,
            cultureNameMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            currencyCode: String? = nil,
            currencyCodeMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            currencyNegativeFormat: String? = nil,
            currencyNegativeFormatMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            currencyPositiveFormat: String? = nil,
            currencyPositiveFormatMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            customDateFormat: String? = nil,
            customSignDateFormat: String? = nil,
            customSignTimeFormat: String? = nil,
            customTimeFormat: String? = nil,
            dateFormat: String? = nil,
            dateFormatMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            effectiveAddressFormat: String? = nil,
            effectiveCalendarType: String? = nil,
            effectiveCurrencyCode: String? = nil,
            effectiveCurrencyNegativeFormat: String? = nil,
            effectiveCurrencyPositiveFormat: String? = nil,
            effectiveCustomDateFormat: String? = nil,
            effectiveCustomTimeFormat: String? = nil,
            effectiveDateFormat: String? = nil,
            effectiveInitialFormat: String? = nil,
            effectiveNameFormat: String? = nil,
            effectiveTimeFormat: String? = nil,
            effectiveTimeZone: String? = nil,
            initialFormat: String? = nil,
            initialFormatMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            nameFormat: String? = nil,
            nameFormatMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            signDateFormat: String? = nil,
            signDateFormatMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            signTimeFormat: String? = nil,
            signTimeFormatMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            timeFormat: String? = nil,
            timeFormatMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            timeZone: String? = nil,
            timeZoneMetadata: Docusign.Esignature.SettingsMetadata? = nil
        ) {
            self.addressFormat = addressFormat
            self.addressFormatMetadata = addressFormatMetadata
            self.allowRegion = allowRegion
            self.calendarType = calendarType
            self.calendarTypeMetadata = calendarTypeMetadata
            self.cultureName = cultureName
            self.cultureNameMetadata = cultureNameMetadata
            self.currencyCode = currencyCode
            self.currencyCodeMetadata = currencyCodeMetadata
            self.currencyNegativeFormat = currencyNegativeFormat
            self.currencyNegativeFormatMetadata = currencyNegativeFormatMetadata
            self.currencyPositiveFormat = currencyPositiveFormat
            self.currencyPositiveFormatMetadata = currencyPositiveFormatMetadata
            self.customDateFormat = customDateFormat
            self.customSignDateFormat = customSignDateFormat
            self.customSignTimeFormat = customSignTimeFormat
            self.customTimeFormat = customTimeFormat
            self.dateFormat = dateFormat
            self.dateFormatMetadata = dateFormatMetadata
            self.effectiveAddressFormat = effectiveAddressFormat
            self.effectiveCalendarType = effectiveCalendarType
            self.effectiveCurrencyCode = effectiveCurrencyCode
            self.effectiveCurrencyNegativeFormat = effectiveCurrencyNegativeFormat
            self.effectiveCurrencyPositiveFormat = effectiveCurrencyPositiveFormat
            self.effectiveCustomDateFormat = effectiveCustomDateFormat
            self.effectiveCustomTimeFormat = effectiveCustomTimeFormat
            self.effectiveDateFormat = effectiveDateFormat
            self.effectiveInitialFormat = effectiveInitialFormat
            self.effectiveNameFormat = effectiveNameFormat
            self.effectiveTimeFormat = effectiveTimeFormat
            self.effectiveTimeZone = effectiveTimeZone
            self.initialFormat = initialFormat
            self.initialFormatMetadata = initialFormatMetadata
            self.nameFormat = nameFormat
            self.nameFormatMetadata = nameFormatMetadata
            self.signDateFormat = signDateFormat
            self.signDateFormatMetadata = signDateFormatMetadata
            self.signTimeFormat = signTimeFormat
            self.signTimeFormatMetadata = signTimeFormatMetadata
            self.timeFormat = timeFormat
            self.timeFormatMetadata = timeFormatMetadata
            self.timeZone = timeZone
            self.timeZoneMetadata = timeZoneMetadata
        }
    }
}
