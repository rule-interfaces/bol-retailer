public import Bol
public import Bol_Retailer_Types

extension Bol.Retailer {
    @frozen public enum Outcome: Hashable, Sendable {
        case succeeded(Bol.Retailer.ProcessStatus)

        case failed(Bol.Retailer.ProcessStatus)

        case timedOut(Bol.Retailer.ProcessStatus)

        case pending(Bol.Retailer.ProcessStatus)
    }
}

extension Bol.Retailer.Path {
    public func follow<Clock: _Concurrency::Clock>(
        _ status: Bol.Retailer.ProcessStatus,
        every interval: Swift.Duration = .seconds(2),
        for limit: Swift.Duration = .seconds(180),
        clock: Clock
    ) async throws(Bol.Retailer.Failure) -> Bol.Retailer.Outcome where Clock.Duration == Swift.Duration {
        var latest = status
        let deadline = clock.now.advanced(by: limit)
        while true {
            switch latest.status {
            case .success: return .succeeded(latest)
            case .failure: return .failed(latest)
            case .timeout: return .timedOut(latest)
            case .pending, .other: break
            }
            guard let id = latest.processStatusId, clock.now < deadline else { return .pending(latest) }
            do {
                try await clock.sleep(for: interval)
            } catch {
                return .pending(latest)
            }
            latest = try await self.shared.processStatus(id).get()
        }
    }
}
