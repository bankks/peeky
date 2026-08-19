import Foundation
import ServiceManagement

@MainActor
final class AppState: ObservableObject {

    @Published var isExtensionEnabled: Bool = false
    @Published var launchAtLogin: Bool = false
    @Published var showsApprovalRequired: Bool = false

    private var pollingTimer: Timer?

    init() {
        launchAtLogin = readLaunchAtLoginState()
        checkExtensionStatus()
        startPollingIfNeeded()
    }

    // MARK: - Extension status

    func checkExtensionStatus() {
        // Quick Look extensions don't have a direct API to query registration status.
        // We use a UserDefaults flag that's set when the user completes setup.
        // We also poll periodically while in setup state.
        let flagSet = UserDefaults.standard.bool(forKey: "peeky.extensionEnabled")
        if flagSet {
            isExtensionEnabled = true
            return
        }

        // On macOS 13+, we can check via EXExtensionManager if desired.
        // For MVP, the UserDefaults flag approach is reliable enough:
        // the Settings view instructs the user to enable in System Settings and return.
        // A "Check Again" button calls this method to refresh.
    }

    func markExtensionEnabled() {
        UserDefaults.standard.set(true, forKey: "peeky.extensionEnabled")
        isExtensionEnabled = true
        stopPolling()
    }

    private func startPollingIfNeeded() {
        guard !isExtensionEnabled else { return }
        pollingTimer = Timer.scheduledTimer(withTimeInterval: 2.0, repeats: true) { [weak self] _ in
            Task { @MainActor in
                self?.checkExtensionStatus()
                if self?.isExtensionEnabled == true {
                    self?.stopPolling()
                }
            }
        }
    }

    private func stopPolling() {
        pollingTimer?.invalidate()
        pollingTimer = nil
    }

    // MARK: - Launch at login

    func setLaunchAtLogin(_ enabled: Bool) {
        if #available(macOS 13.0, *) {
            setLaunchAtLoginModern(enabled)
        }
        // macOS 12: not supported (no helper bundle target in this project)
    }

    @available(macOS 13.0, *)
    private func setLaunchAtLoginModern(_ enabled: Bool) {
        let service = SMAppService.mainApp
        do {
            if enabled {
                try service.register()
            } else {
                try service.unregister()
            }
            let status = service.status
            handleSMStatus(status)
        } catch {
            launchAtLogin = !enabled
        }
    }

    @available(macOS 13.0, *)
    private func handleSMStatus(_ status: SMAppService.Status) {
        switch status {
        case .enabled:
            launchAtLogin = true
            showsApprovalRequired = false
        case .requiresApproval:
            launchAtLogin = false
            showsApprovalRequired = true
        case .notRegistered, .notFound:
            launchAtLogin = false
            showsApprovalRequired = false
        @unknown default:
            launchAtLogin = false
        }
    }

    private func readLaunchAtLoginState() -> Bool {
        if #available(macOS 13.0, *) {
            return SMAppService.mainApp.status == .enabled
        }
        return false
    }
}
