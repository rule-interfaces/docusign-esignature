import Docusign_Esignature
import Testing

@Suite struct `Docusign.Esignature.Token Tests` {}

extension `Docusign.Esignature.Token Tests` {
    @Test
    func `a token made from text is written as that text`() {
        let text = Swift::String(repeating: "t", count: 8)
        let token = Docusign.Esignature.Token(text)

        #expect(token.description == "tttttttt")
        #expect(token.rawValue == "tttttttt")
    }
}
