public import Bol
public import Bol_Retailer_Types

extension Bol.Retailer {
    /// What became of a process that a call started.
    @frozen public enum Outcome: Hashable, Sendable {
        case succeeded(Bol.Retailer.ProcessStatus)

        /// bol could not do it; `errorMessage` says why.
        case failed(Bol.Retailer.ProcessStatus)

        /// bol gave up (`TIMEOUT`): send the request again.
        case timedOut(Bol.Retailer.ProcessStatus)

        /// The process had not ended when the following ended: the time it was given passed, the task was cancelled,
        /// or bol gave no id to ask by.
        case pending(Bol.Retailer.ProcessStatus)
    }
}

extension Bol.Retailer.Path {
    /// Asks for the process status of `status`, as a call that changes something gives it, until it has ended or
    /// `limit` has passed. A status that bol no longer keeps (after about a day) is refused with a failure.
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
