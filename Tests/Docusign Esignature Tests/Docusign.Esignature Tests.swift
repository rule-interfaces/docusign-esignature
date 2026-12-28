#if HTTPClient
    import Byte
    import Docusign_Esignature
    import Docusign_Esignature_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Docusign.Esignature Tests` {}

    extension `Docusign.Esignature Tests` {
        private static func sent(_ call: (Docusign.Esignature.Path) async throws -> Void) async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: "{}".utf8.map(Byte.init(bitPattern:)))
            }
            let client = try Docusign.Esignature.client(at: IETF.RFC.`3986`.URI("https://na4.docusign.net"), token: "token", over: network)
            try await call(Docusign.Esignature.Path(Docusign.Esignature.API(over: client)))
            return try #require(asked.withLock { $0.first })
        }

        @Test
        func `the client sends a whole request to the account's address, with the access token`() async throws {
            let request = try await Self.sent { api in
                _ = try await api.account("12345").envelope("abc").update(.init(), .init(emailSubject: "Please sign", status: "sent"))
            }

            #expect(request.method == .put)
            #expect(request.target.reference == "https://na4.docusign.net/restapi/v2.1/accounts/12345/envelopes/abc")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer token"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"emailSubject":"Please sign","status":"sent"}"#)
        }

        @Test
        func `the region of the account is its address`() async throws {
            let request = try await Self.sent { api in
                _ = try await api.account("12345").users.list(count: "10")
            }

            #expect(request.method == .get)
            #expect(request.target.reference == "https://na4.docusign.net/restapi/v2.1/accounts/12345/users?count=10")
        }
    }
#endif
