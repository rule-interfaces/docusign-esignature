import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationStatus: Hashable, Sendable, JSON.Coded {
        @Named("accessCodeResult")
        public var accessCodeResult: Docusign.Esignature.EventResult?
        @Named("ageVerifyResult")
        public var ageVerifyResult: Docusign.Esignature.EventResult?
        @Named("anySocialIDResult")
        public var anySocialIdResult: Docusign.Esignature.EventResult?
        @Named("facebookResult")
        public var facebookResult: Docusign.Esignature.EventResult?
        @Named("googleResult")
        public var googleResult: Docusign.Esignature.EventResult?
        @Named("identityVerificationResult")
        public var identityVerificationResult: Docusign.Esignature.EventResult?
        @Named("idLookupResult")
        public var idLookupResult: Docusign.Esignature.EventResult?
        @Named("idQuestionsResult")
        public var idQuestionsResult: Docusign.Esignature.EventResult?
        @Named("linkedinResult")
        public var linkedinResult: Docusign.Esignature.EventResult?
        @Named("liveIDResult")
        public var liveIdResult: Docusign.Esignature.EventResult?
        @Named("ofacResult")
        public var ofacResult: Docusign.Esignature.EventResult?
        @Named("openIDResult")
        public var openIdResult: Docusign.Esignature.EventResult?
        @Named("phoneAuthResult")
        public var phoneAuthResult: Docusign.Esignature.EventResult?
        @Named("salesforceResult")
        public var salesforceResult: Docusign.Esignature.EventResult?
        @Named("signatureProviderResult")
        public var signatureProviderResult: Docusign.Esignature.EventResult?
        @Named("smsAuthResult")
        public var smsAuthResult: Docusign.Esignature.EventResult?
        @Named("sTANPinResult")
        public var sTanPinResult: Docusign.Esignature.EventResult?
        @Named("twitterResult")
        public var twitterResult: Docusign.Esignature.EventResult?
        @Named("yahooResult")
        public var yahooResult: Docusign.Esignature.EventResult?

        @inline(never)
        public init(
            accessCodeResult: Docusign.Esignature.EventResult? = nil,
            ageVerifyResult: Docusign.Esignature.EventResult? = nil,
            anySocialIdResult: Docusign.Esignature.EventResult? = nil,
            facebookResult: Docusign.Esignature.EventResult? = nil,
            googleResult: Docusign.Esignature.EventResult? = nil,
            identityVerificationResult: Docusign.Esignature.EventResult? = nil,
            idLookupResult: Docusign.Esignature.EventResult? = nil,
            idQuestionsResult: Docusign.Esignature.EventResult? = nil,
            linkedinResult: Docusign.Esignature.EventResult? = nil,
            liveIdResult: Docusign.Esignature.EventResult? = nil,
            ofacResult: Docusign.Esignature.EventResult? = nil,
            openIdResult: Docusign.Esignature.EventResult? = nil,
            phoneAuthResult: Docusign.Esignature.EventResult? = nil,
            salesforceResult: Docusign.Esignature.EventResult? = nil,
            signatureProviderResult: Docusign.Esignature.EventResult? = nil,
            smsAuthResult: Docusign.Esignature.EventResult? = nil,
            sTanPinResult: Docusign.Esignature.EventResult? = nil,
            twitterResult: Docusign.Esignature.EventResult? = nil,
            yahooResult: Docusign.Esignature.EventResult? = nil
        ) {
            self.accessCodeResult = accessCodeResult
            self.ageVerifyResult = ageVerifyResult
            self.anySocialIdResult = anySocialIdResult
            self.facebookResult = facebookResult
            self.googleResult = googleResult
            self.identityVerificationResult = identityVerificationResult
            self.idLookupResult = idLookupResult
            self.idQuestionsResult = idQuestionsResult
            self.linkedinResult = linkedinResult
            self.liveIdResult = liveIdResult
            self.ofacResult = ofacResult
            self.openIdResult = openIdResult
            self.phoneAuthResult = phoneAuthResult
            self.salesforceResult = salesforceResult
            self.signatureProviderResult = signatureProviderResult
            self.smsAuthResult = smsAuthResult
            self.sTanPinResult = sTanPinResult
            self.twitterResult = twitterResult
            self.yahooResult = yahooResult
        }
    }
}
