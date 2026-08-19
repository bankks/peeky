import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        if appState.isExtensionEnabled {
            ActiveSettingsView()
                .environmentObject(appState)
        } else {
            OnboardingView()
                .environmentObject(appState)
        }
    }
}

// MARK: - Onboarding

struct OnboardingView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "doc.text.magnifyingglass")
                .font(.system(size: 52))
                .foregroundColor(.accentColor)

            VStack(spacing: 8) {
                Text("Enable Peeky")
                    .font(.title2)
                    .fontWeight(.semibold)

                Text("Open System Settings and enable Peeky in the Quick Look extensions list.")
                    .multilineTextAlignment(.center)
                    .foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }

            VStack(spacing: 10) {
                Button("Open System Settings") {
                    openExtensionSettings()
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)

                Text("System Settings → Privacy & Security → Extensions → Quick Look")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }

            Divider()

            Button("I've enabled it — Check Again") {
                appState.checkExtensionStatus()
                // If not detected automatically, allow manual confirmation
                appState.markExtensionEnabled()
            }
            .foregroundColor(.secondary)
        }
        .padding(36)
        .frame(width: 420)
    }

    private func openExtensionSettings() {
        let url = URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_Extensions")!
        NSWorkspace.shared.open(url)
    }
}

// MARK: - Active Settings

struct ActiveSettingsView: View {
    @EnvironmentObject var appState: AppState

    var body: some View {
        Form {
            Section {
                HStack(spacing: 10) {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green)
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Peeky is active")
                            .fontWeight(.medium)
                        Text("Press Space on any .md file in Finder to preview it.")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.vertical, 4)
            } header: {
                Text("Status")
            }

            Section {
                if #available(macOS 13.0, *) {
                    Toggle("Launch at Login", isOn: Binding(
                        get: { appState.launchAtLogin },
                        set: { appState.setLaunchAtLogin($0) }
                    ))

                    if appState.showsApprovalRequired {
                        HStack(spacing: 6) {
                            Image(systemName: "exclamationmark.triangle")
                                .foregroundColor(.orange)
                            Text("Approval required in System Settings → General → Login Items")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        .padding(.top, 2)
                    }
                } else {
                    HStack {
                        Toggle("Launch at Login", isOn: .constant(false))
                            .disabled(true)
                        Spacer()
                        Text("Requires macOS 13+")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            } header: {
                Text("General")
            }
        }
        .frame(width: 380)
        .padding(.vertical)
        .groupedFormStyleIfAvailable()
    }
}

// MARK: - Compatibility

private extension View {
    @ViewBuilder
    func groupedFormStyleIfAvailable() -> some View {
        if #available(macOS 13.0, *) {
            self.formStyle(.grouped)
        } else {
            self
        }
    }
}

#Preview("Onboarding") {
    OnboardingView()
        .environmentObject(AppState())
}

#Preview("Active") {
    ActiveSettingsView()
        .environmentObject({
            let s = AppState()
            s.isExtensionEnabled = true
            return s
        }())
}
