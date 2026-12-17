import Foundation

struct Transcriber {
    var model = "whisper-1"
    /// Uploads the whole recording in one request; the API rejects files over 25 MB.
    func transcribe() async throws -> String {
        ""
    }
}
