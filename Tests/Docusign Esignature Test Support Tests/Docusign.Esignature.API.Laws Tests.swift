import Byte
import Docusign_Esignature
import Docusign_Esignature_Test_Support
import Testing

@Suite struct `Docusign.Esignature.API.Laws Tests` {}

extension `Docusign.Esignature.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Docusign.Esignature.API.Call = .accounts(.envelopes(.documents(.get(.init(accountId: "12345", envelopeId: "abc", documentId: "1", .init())))))
        let api = Docusign.Esignature.API(sending: { request in
            guard request.target.reference == "/restapi/v2.1/accounts/12345/envelopes/abc/documents/1" else {
                return HTTP.Router.Response(status: .notFound)
            }
            return HTTP.Router.Response(status: .ok, headers: [], content: [Byte(bitPattern: 0x25)])
        })

        #expect(try Docusign.Esignature.API.router.request(for: call).target.reference == "/restapi/v2.1/accounts/12345/envelopes/abc/documents/1")
        #expect(try Docusign.Esignature.API.Laws.reads(call))
        #expect(try await Docusign.Esignature.Path(api).account("12345").envelope("abc").document("1").get() == [Byte(bitPattern: 0x25)])
    }
}
