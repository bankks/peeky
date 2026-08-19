import Foundation
import libcmark_gfm

/// Converts a Markdown string to a complete HTML document ready for WKWebView.
/// Parsing uses cmark-gfm for full GitHub Flavored Markdown support.
/// Syntax highlighting is applied client-side via the bundled Highlight.js.
struct MarkdownRenderer {

    func render(markdown: String, fileURL: URL) -> String {
        let htmlFragment = parseMarkdown(markdown)
        let inlinedHTML = ImageInliner.inlineImages(in: htmlFragment, relativeTo: fileURL)
        return assembleDocument(body: inlinedHTML)
    }

    // MARK: - Markdown → HTML

    private func parseMarkdown(_ markdown: String) -> String {
        let options: Int32 = CMARK_OPT_UNSAFE    // allow raw HTML passthrough
                           | CMARK_OPT_SMART     // smart punctuation (curly quotes, em-dashes)
                           | CMARK_OPT_GITHUB_PRE_LANG // use data-lang attribute on <pre>

        guard let parser = cmark_parser_new(options) else {
            return "<p>Error: failed to initialize Markdown parser.</p>"
        }
        defer { cmark_parser_free(parser) }

        // Register GFM extensions (tables, strikethrough, task lists, autolinks)
        cmark_gfm_core_extensions_ensure_registered()
        for name in ["table", "strikethrough", "tasklist", "autolink"] {
            if let ext = cmark_find_syntax_extension(name) {
                cmark_parser_attach_syntax_extension(parser, ext)
            }
        }

        cmark_parser_feed(parser, markdown, markdown.utf8.count)

        guard let document = cmark_parser_finish(parser) else {
            return "<p>Error: failed to parse Markdown.</p>"
        }
        defer { cmark_node_free(document) }

        // cmark_render_html returns a malloc'd C string — must be freed
        guard let rawHTML = cmark_render_html(document, options, nil) else {
            return "<p>Error: failed to render HTML.</p>"
        }
        defer { free(rawHTML) }

        return String(cString: rawHTML)
    }

    // MARK: - HTML document assembly

    private func assembleDocument(body: String) -> String {
        let css = loadResource("style", ext: "css")
        let js = loadResource("highlight.min", ext: "js")

        return """
        <!DOCTYPE html>
        <html>
        <head>
        <meta charset="utf-8">
        <meta name="color-scheme" content="light dark">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <style>
        \(css)
        </style>
        </head>
        <body>
        <article class="markdown-body">
        \(body)
        </article>
        <script>
        \(js)
        </script>
        <script>
        document.querySelectorAll('pre code').forEach(function(block) {
            hljs.highlightElement(block);
        });
        </script>
        </body>
        </html>
        """
    }

    private func loadResource(_ name: String, ext: String) -> String {
        guard let url = Bundle(for: PreviewViewController.self)
                .url(forResource: name, withExtension: ext),
              let content = try? String(contentsOf: url, encoding: .utf8) else {
            return ""
        }
        return content
    }
}
