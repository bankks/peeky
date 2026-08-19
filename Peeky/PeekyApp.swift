import SwiftUI

@main
struct PeekyApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var delegate
    @StateObject private var appState = AppState()

    var body: some Scene {
        // Settings window — available on all deployment targets (macOS 11+)
        WindowGroup("Peeky", id: "settings") {
            SettingsView()
                .environmentObject(appState)
                .onAppear { appState.checkExtensionStatus() }
        }
        // defaultSize and windowResizability require macOS 13+
        // On macOS 12, the window uses its default size

        // macOS 13+: native MenuBarExtra replaces AppDelegate NSStatusItem
        if #available(macOS 13.0, *) {
            MenuBarExtra {
                MenuBarContent()
                    .environmentObject(appState)
            } label: {
                Image(systemName: "doc.text.magnifyingglass")
            }
            .menuBarExtraStyle(.menu)

            // Settings scene provides Cmd+, shortcut and standard settings window
            Settings {
                SettingsView()
                    .environmentObject(appState)
                    .onAppear { appState.checkExtensionStatus() }
            }
        }
    }
}

// MARK: - AppDelegate (macOS 12 status item + shared first-launch logic)

final class AppDelegate: NSObject, NSApplicationDelegate {
    var statusItem: NSStatusItem?

    func applicationDidFinishLaunching(_ notification: Notification) {
        // macOS 12: create NSStatusItem manually (macOS 13+ uses MenuBarExtra)
        if #unavailable(macOS 13.0) {
            setupLegacyStatusItem()
        }

        // First launch: open settings window automatically
        let hasEverEnabled = UserDefaults.standard.bool(forKey: "peeky.extensionEnabled")
        if !hasEverEnabled {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                NSApp.activate(ignoringOtherApps: true)
            }
        }
    }

    private func setupLegacyStatusItem() {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        if let button = statusItem?.button {
            button.image = NSImage(systemSymbolName: "doc.text.magnifyingglass",
                                   accessibilityDescription: "Peeky")
            button.image?.isTemplate = true
        }

        let menu = NSMenu()
        menu.addItem(NSMenuItem(title: "Settings…", action: #selector(openSettings), keyEquivalent: ","))
        menu.addItem(.separator())
        let quitItem = NSMenuItem(title: "Quit Peeky", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q")
        menu.addItem(quitItem)
        statusItem?.menu = menu
    }

    @objc private func openSettings() {
        NSApp.activate(ignoringOtherApps: true)
        // Open the WindowGroup with id "settings"
        for window in NSApp.windows {
            if window.title == "Peeky" {
                window.makeKeyAndOrderFront(nil)
                return
            }
        }
    }
}
