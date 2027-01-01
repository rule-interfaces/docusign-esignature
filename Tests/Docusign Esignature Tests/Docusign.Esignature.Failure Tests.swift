import Byte
import Docusign_Esignature
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

#if HTTPClient
    import HTTP_Client
    import HTTP_Client_Interface
#endif

@Suite struct `Docusign.Esignature.Failure Tests` {}

extension `Docusign.Esignature.Failure Tests` {
    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Docusign.Esignature.Failure.refused(.badRequest, code: "INVALID_REQUEST_PARAMETER", reason: "no email")
        var response = HTTP.Router.Response(status: .ok)
        try Docusign.Esignature.Failure.refusal.serialize(failure, into: &response)

        #expect(try Docusign.Esignature.Failure.refusal.parse(&response) == failure)
    }

    @Test
    func `a reply that cannot be read fails as unreadable`() async {
        let api = Docusign.Esignature.API(sending: { _ in
            HTTP.Router.Response(status: .ok, headers: [], content: "Bad Gateway".utf8.map(Byte.init(bitPattern:)))
        })

        await #expect(throws: Docusign.Esignature.Failure.unreadable) {
            _ = try await Docusign.Esignature.Path(api).account("12345").users.list()
        }
    }

    #if HTTPClient
        @Test
        func `a call that reaches no server fails as unreachable`() async {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in throw .unreachable }

            await #expect(throws: Docusign.Esignature.Failure.unreachable) {
                _ = try await Docusign.Esignature.Path(Docusign.Esignature.API(over: network)).account("12345").users.list()
            }
        }
    #endif
}
