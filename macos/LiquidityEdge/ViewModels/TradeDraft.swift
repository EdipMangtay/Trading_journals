import Foundation
import Observation

enum TradeOutcome: String, CaseIterable, Identifiable {
    case win = "Kazanç (Win)"
    case breakeven = "Başabaş (BE)"
    case loss = "Zarar (Loss)"
    var id: String { rawValue }
    var shortLabel: String {
        switch self {
        case .win: return "Win"
        case .breakeven: return "BE"
        case .loss: return "Loss"
        }
    }
}

@MainActor @Observable final class TradeDraft {
    var record: TradeRecord
    var screenshots: [ScreenshotDraft] = []
    var accountID: UUID?
    var error: String?
    let isNew: Bool
    init(record: TradeRecord?) { self.record = record ?? TradeRecord(); isNew = record == nil }
    var outcome: TradeOutcome {
        if record.isBreakevenOutcome { return .breakeven }
        return record.isWin ? .win : .loss
    }
    func loadAttachments(from store: JournalStore) {
        accountID = isNew ? store.selectedAccount.id : store.accountID(for: record.id)
        do { screenshots = try (store.model(record.id)?.screenshots ?? []).map(ScreenshotDraft.init) }
        catch { self.error = error.localizedDescription }
    }
    func applyOutcome(_ target: TradeOutcome) {
        switch target {
        case .breakeven:
            record.isBreakeven = true
            record.grossPnL = 0
            record.rMultiple = 0
        case .win:
            record.isBreakeven = false
            if record.grossPnL < 0 {
                record.grossPnL = abs(record.grossPnL)
            }
            if let r = record.rMultiple, r < 0 {
                record.rMultiple = abs(r)
            } else if record.grossPnL == 0 && (record.rMultiple == nil || record.rMultiple == 0) {
                if let risk = record.riskDollars, risk > 0 {
                    applyRMultiple(1.0)
                }
            }
        case .loss:
            record.isBreakeven = false
            if record.grossPnL > 0 {
                record.grossPnL = -abs(record.grossPnL)
            }
            if let r = record.rMultiple, r > 0 {
                record.rMultiple = -abs(r)
            } else if record.grossPnL == 0 && (record.rMultiple == nil || record.rMultiple == 0) {
                if let risk = record.riskDollars, risk > 0 {
                    applyRMultiple(-1.0)
                }
            }
        }
    }
    func calculateR() {
        guard let risk = record.riskDollars, risk > 0 else { error = "R hesaplamak için pozitif risk tutarı gir."; return }
        if record.isBreakeven {
            record.rMultiple = 0
            return
        }
        record.rMultiple = (record.netPnL / risk * 100).rounded() / 100
    }
    func applyRiskPercent(from accountBalance: Double) {
        guard let pct = record.riskPercent, pct >= 0, accountBalance > 0 else { return }
        record.riskDollars = (accountBalance * pct / 100 * 100).rounded() / 100
    }
    func applyRMultiple(_ r: Double) {
        if abs(r) < 1e-9 {
            record.isBreakeven = true
            record.rMultiple = 0
            record.grossPnL = 0
            return
        }
        record.isBreakeven = false
        record.rMultiple = r
        if let risk = record.riskDollars, risk > 0 {
            record.grossPnL = ((r * risk + record.fees) * 100).rounded() / 100
        }
    }
    func save(into store: JournalStore) -> Bool {
        do { try store.save(record, screenshots: screenshots, accountID: accountID); return true }
        catch { self.error = error.localizedDescription; return false }
    }
}
