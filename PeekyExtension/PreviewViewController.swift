import Cocoa
import Quartz
import WebKit

/// Renders Markdown previews by owning a WKWebView directly, instead of returning a
/// QLPreviewReply(dataOfContentType: .html, ...) for the system to host generically.
/// That reply path routes through Apple's internal QLPreviewExtensionViewController,
/// which hangs indefinitely without the com.apple.security.network.client entitlement —
/// WKWebView's out-of-process WebContent helper needs it purely to complete its XPC
/// handshake inside a sandbox, even for fully local/offline content (see
/// PeekyExtension.entitlements). Owning the WebView directly here keeps that
/// requirement explicit and avoids depending on Apple's own extension ever fixing it.
final class PreviewViewController: NSViewController, QLPreviewingController {

    private var webView: WKWebView!

    override func loadView() {
        let container = NSView(frame: NSRect(x: 0, y: 0, width: 800, height: 600))

        webView = WKWebView(frame: container.bounds, configuration: WKWebViewConfiguration())
        webView.translatesAutoresizingMaskIntoConstraints = false

        container.addSubview(webView)
        NSLayoutConstraint.activate([
            webView.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            webView.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            webView.topAnchor.constraint(equalTo: container.topAnchor),
            webView.bottomAnchor.constraint(equalTo: container.bottomAnchor)
        ])

        view = container
        preferredContentSize = NSSize(width: 800, height: 600)
    }

    func preparePreviewOfFile(at url: URL, completionHandler handler: @escaping (Error?) -> Void) {
        // Read file — Data(contentsOf:) releases the file handle immediately on scope exit
        guard let data = try? Data(contentsOf: url) else {
            webView.loadHTMLString(errorHTML(message: "Unable to read file: \(url.lastPathComponent)"), baseURL: nil)
            handler(nil)
            return
        }

        // Attempt UTF-8 first, fall back to Latin-1 for legacy files
        guard let markdownText = String(data: data, encoding: .utf8)
                ?? String(data: data, encoding: .isoLatin1) else {
            webView.loadHTMLString(errorHTML(message: "File does not appear to be a text file."), baseURL: nil)
            handler(nil)
            return
        }

        if markdownText.isEmpty {
            webView.loadHTMLString(errorHTML(message: "This Markdown file is empty."), baseURL: nil)
            handler(nil)
            return
        }

        // Render Markdown → HTML
        let renderer = MarkdownRenderer()
        let html = renderer.render(markdown: markdownText, fileURL: url)

        webView.loadHTMLString(html, baseURL: url.deletingLastPathComponent())
        handler(nil)
    }

    // MARK: - Error states

    private func errorHTML(message: String) -> String {
        """
        <!DOCTYPE html>
        <html>
        <head>
        <meta charset="utf-8">
        <meta name="color-scheme" content="light dark">
        <style>
        body {
            font-family: -apple-system, sans-serif;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
            margin: 0;
            background: light-dark(#fff, #1c1c1e);
            color: light-dark(#3c3c43, #ebebf5);
        }
        .error {
            text-align: center;
            padding: 40px;
            opacity: 0.6;
        }
        .icon { font-size: 40px; margin-bottom: 12px; }
        p { margin: 0; font-size: 15px; }
        </style>
        </head>
        <body>
        <div class="error">
            <div class="icon">⚠️</div>
            <p>\(message)</p>
        </div>
        </body>
        </html>
        """
    }
}
