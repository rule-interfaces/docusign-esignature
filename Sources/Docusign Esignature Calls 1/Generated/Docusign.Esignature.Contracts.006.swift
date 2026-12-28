import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts.API.CurrentUser.Notary {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jurisdictions: Jurisdictions.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.NotaryJurisdictionList
            func create(_ request: DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions.Request.Create) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.NotaryJurisdiction
            func get(jurisdictionId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.NotaryJurisdiction
            func update(
                jurisdictionId: String,
                _ request: DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.NotaryJurisdiction
            func delete(jurisdictionId: String) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions: HTTP.Interface {}

extension DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/current_user/notary/jurisdictions"
    }
}

extension DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/current_user/notary/jurisdictions"
        HTTP.Body.json(DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions.Request.Create.self)
    }
}

extension DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/current_user/notary/jurisdictions"
        \.jurisdictionId
    }
}

extension DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/current_user/notary/jurisdictions"
        \.jurisdictionId
        HTTP.Body.json(DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions.Request.Update.self)
    }
}

extension DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/current_user/notary/jurisdictions"
        \.jurisdictionId
    }
}

extension DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions {
    public enum Request {}
}

extension DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("commissionExpiration")
        public var commissionExpiration: String?
        @Named("commissionId")
        public var commissionId: String?
        public var county: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        public var jurisdiction: Docusign.Esignature.Jurisdiction?
        @Named("registeredName")
        public var registeredName: String?
        @Named("sealType")
        public var sealType: String?

        public init(
            commissionExpiration: String? = nil,
            commissionId: String? = nil,
            county: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            jurisdiction: Docusign.Esignature.Jurisdiction? = nil,
            registeredName: String? = nil,
            sealType: String? = nil
        ) {
            self.commissionExpiration = commissionExpiration
            self.commissionId = commissionId
            self.county = county
            self.errorDetails = errorDetails
            self.jurisdiction = jurisdiction
            self.registeredName = registeredName
            self.sealType = sealType
        }
    }
}

extension DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("commissionExpiration")
        public var commissionExpiration: String?
        @Named("commissionId")
        public var commissionId: String?
        public var county: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        public var jurisdiction: Docusign.Esignature.Jurisdiction?
        @Named("registeredName")
        public var registeredName: String?
        @Named("sealType")
        public var sealType: String?

        public init(
            commissionExpiration: String? = nil,
            commissionId: String? = nil,
            county: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            jurisdiction: Docusign.Esignature.Jurisdiction? = nil,
            registeredName: String? = nil,
            sealType: String? = nil
        ) {
            self.commissionExpiration = commissionExpiration
            self.commissionId = commissionId
            self.county = county
            self.errorDetails = errorDetails
            self.jurisdiction = jurisdiction
            self.registeredName = registeredName
            self.sealType = sealType
        }
    }
}
