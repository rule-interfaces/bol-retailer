public import Bol
import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Bol.Retailer.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Bol.Retailer.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Bol.Retailer.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Bol.Retailer.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Bol.Retailer.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Bol.Retailer.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, title: explanation?.title, detail: explanation?.detail, violations: explanation?.violations ?? [])
    }

    public func serialize(_ output: Bol.Retailer.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let title, let detail, let violations) = output else { throw .unprintable }
        buffer.status = status
        guard title != nil || detail != nil || !violations.isEmpty else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            let explanation = Bol.Retailer.Failure.Explanation(title: title, detail: detail, violations: violations.isEmpty ? nil : violations)
            try Bol.Retailer.Failure.Explanation.coder.serialize(explanation, into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Bol.Retailer.Failure.Refusal: Swift.Equatable {}
extension Bol.Retailer.Failure.Refusal: Swift.Hashable {}
