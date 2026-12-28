#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Docusign_Esignature
    import Docusign_Esignature_HTTP_Client
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Client`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let token: Docusign.Esignature.Token = "token"
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://demo.docusign.net/restapi")
            // CEILING: the bearer token's text, its field and the two steps of the client that it is added to.
            Self.record("Docusign.Esignature.client(at:token:over:)", expected: 11) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Docusign.Esignature.client(at: origin, token: token, over: network))
                } catch {}
            }
        }
    }
#endif
