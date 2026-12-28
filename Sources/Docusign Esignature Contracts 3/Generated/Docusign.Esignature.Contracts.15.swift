import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts3.Accounts.Watermark {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func update(accountId: String, _ request: DocusignEsignatureContracts3.Accounts.Watermark.Preview.Request.Update) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Watermark
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Watermark.Preview: HTTP.Interface {}

extension DocusignEsignatureContracts3.Accounts.Watermark.Preview.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "watermark/preview"
        HTTP.Body.json(DocusignEsignatureContracts3.Accounts.Watermark.Preview.Request.Update.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Watermark.Preview {
    public enum Request {}
}

extension DocusignEsignatureContracts3.Accounts.Watermark.Preview.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("displayAngle")
        public var displayAngle: String?
        public var enabled: String?
        public var font: String?
        @Named("fontColor")
        public var fontColor: String?
        @Named("fontSize")
        public var fontSize: String?
        public var id: String?
        @Named("imageBase64")
        public var imageBase64: String?
        public var transparency: String?
        @Named("watermarkText")
        public var watermarkText: String?

        public init(
            displayAngle: String? = nil,
            enabled: String? = nil,
            font: String? = nil,
            fontColor: String? = nil,
            fontSize: String? = nil,
            id: String? = nil,
            imageBase64: String? = nil,
            transparency: String? = nil,
            watermarkText: String? = nil
        ) {
            self.displayAngle = displayAngle
            self.enabled = enabled
            self.font = font
            self.fontColor = fontColor
            self.fontSize = fontSize
            self.id = id
            self.imageBase64 = imageBase64
            self.transparency = transparency
            self.watermarkText = watermarkText
        }
    }
}
