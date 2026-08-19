import Foundation

/// Replaces relative `<img src="...">` paths in HTML with inline base64 data URIs.
/// This is required because the Quick Look sandbox prevents WKWebView from loading
/// local file:// URLs that aren't the temp file itself.
struct ImageInliner {

    private static let imgPattern = try! NSRegularExpression(
        pattern: #"<img([^>]*)\ssrc=(["'])(?!https?://|data:)([^"']+)\2([^>]*)>"#,
        options: [.caseInsensitive]
    )

    static func inlineImages(in html: String, relativeTo fileURL: URL) -> String {
        let directoryURL = fileURL.deletingLastPathComponent()
        let nsHTML = html as NSString
        let range = NSRange(location: 0, length: nsHTML.length)
        var result = html

        // Process matches in reverse order to preserve string indices
        let matches = imgPattern.matches(in: html, range: range).reversed()
        for match in matches {
            guard let srcRange = Range(match.range(at: 3), in: html) else { continue }
            let relativePath = String(html[srcRange])

            let imageURL = directoryURL.appendingPathComponent(relativePath)
            guard let imageData = try? Data(contentsOf: imageURL) else { continue }

            let mimeType = mimeType(for: imageURL.pathExtension)
            let base64 = imageData.base64EncodedString()
            let dataURI = "data:\(mimeType);base64,\(base64)"

            // Replace the src attribute value
            if let matchRange = Range(match.range, in: result) {
                let original = String(result[matchRange])
                let replaced = original.replacingOccurrences(of: relativePath, with: dataURI)
                result.replaceSubrange(matchRange, with: replaced)
            }
        }
        return result
    }

    private static func mimeType(for ext: String) -> String {
        switch ext.lowercased() {
        case "png":  return "image/png"
        case "jpg", "jpeg": return "image/jpeg"
        case "gif":  return "image/gif"
        case "webp": return "image/webp"
        case "svg":  return "image/svg+xml"
        case "ico":  return "image/x-icon"
        default:     return "image/png"
        }
    }
}
