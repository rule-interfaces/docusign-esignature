import Byte
public import Coder
public import Docusign_Esignature_Types_1
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Docusign.Esignature.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Docusign.Esignature.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Docusign.Esignature.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Docusign.Esignature.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var details: Docusign.Esignature.ErrorDetails?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                details = try Docusign.Esignature.ErrorDetails.coder.parse(content.span)
            } catch {
                details = nil
            }
        }
        input.content = nil
        return .refused(input.status, code: details?.errorCode, reason: details?.message)
    }

    public func serialize(_ output: Docusign.Esignature.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard code != nil || reason != nil else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Docusign.Esignature.ErrorDetails.coder.serialize(Docusign.Esignature.ErrorDetails(errorCode: code, message: reason), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Docusign.Esignature.Failure.Refusal: Swift.Equatable {}
extension Docusign.Esignature.Failure.Refusal: Swift.Hashable {}
