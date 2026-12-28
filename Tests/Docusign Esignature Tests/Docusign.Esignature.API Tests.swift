import Byte
import Docusign_Esignature
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

@Suite struct `Docusign.Esignature.API Tests` {}

extension `Docusign.Esignature.API Tests` {
    static func answering(_ status: IETF.RFC.`9110`.Status, _ content: [Byte]) -> Docusign.Esignature.Path {
        Docusign.Esignature.Path(
            Docusign.Esignature.API(sending: { _ in HTTP.Router.Response(status: status, headers: [], content: content) })
        )
    }

    static func bytes(_ text: Swift.String) -> [Byte] {
        text.utf8.map(Byte.init(bitPattern:))
    }

    @Test
    func `a document comes back as its bytes`() async throws {
        let document: [Byte] = Self.bytes("%PDF-1.7\n") + [0x00, 0xFF, 0x80, 0x0D, 0x0A].map { Byte(bitPattern: $0) }
        let api = Self.answering(.ok, document)

        #expect(try await api.account("12345").envelope("abc").document("combined").get() == document)
    }

    @Test
    func `a list of envelopes is read with its counts`() async throws {
        let api = Self.answering(.ok, Self.bytes(#"{"resultSetSize":"1","totalSetSize":"1","envelopes":[{"envelopeId":"abc","status":"sent"}]}"#))
        let reply = try await api.account("12345").envelopes.list(fromDate: "2026-01-01")

        #expect(reply.resultSetSize == "1")
        #expect(reply.envelopes?.first?.envelopeId == "abc")
        #expect(reply.envelopes?.first?.status == "sent")
    }

    @Test
    func `a refusal gives the status, Docusign's error code and its words`() async throws {
        let api = Self.answering(.unauthorized, Self.bytes(#"{"errorCode":"AUTHORIZATION_INVALID_TOKEN","message":"The access token provided is expired, revoked or malformed."}"#))

        await #expect(
            throws: Docusign.Esignature.Failure.refused(
                .unauthorized,
                code: "AUTHORIZATION_INVALID_TOKEN",
                reason: "The access token provided is expired, revoked or malformed."
            )
        ) {
            try await api.account("12345").users.list()
        }
    }
}
