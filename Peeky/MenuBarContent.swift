import SwiftUI

// MenuBarContent is only used inside MenuBarExtra, which requires macOS 13+
@available(macOS 13.0, *)
struct MenuBarContent: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.openWindow) private var openWindow

    var body: some View {
        // Status label (non-interactive)
        if appState.isExtensionEnabled {
            Label("Peeky is Active", systemImage: "checkmark.circle.fill")
                .foregroundColor(.secondary)
        } else {
            Label("Extension Not Enabled", systemImage: "exclamationmark.triangle.fill")
                .foregroundColor(.orange)
        }

        Divider()

        Button("Settings...") {
            openSettingsWindow()
        }
        .keyboardShortcut(",", modifiers: .command)

        Divider()

        if #available(macOS 13.0, *) {
            Toggle("Launch at Login", isOn: Binding(
                get: { appState.launchAtLogin },
                set: { appState.setLaunchAtLogin($0) }
            ))
        } else {
            Text("Launch at Login (requires macOS 13+)")
                .foregroundColor(.secondary)
                .disabled(true)
        }

        Divider()

        Button("Quit Peeky") {
            NSApplication.shared.terminate(nil)
        }
        .keyboardShortcut("q", modifiers: .command)
    }

    private func openSettingsWindow() {
        if #available(macOS 13.0, *) {
            NSApp.sendAction(Selector(("showSettingsWindow:")), to: nil, from: nil)
        } else {
            openWindow(id: "settings")
        }
        NSApp.activate(ignoringOtherApps: true)
    }
}
