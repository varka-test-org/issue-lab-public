import AVFoundation

final class Recorder: ObservableObject {
    @Published private(set) var isRecording = false
    @Published private(set) var lastTranscript = ""
    private let engine = AVAudioEngine()
    private let transcriber = Transcriber()

    func start() throws {
        // The input node is bound to the default device at start; a later device change is not followed.
        engine.inputNode.installTap(onBus: 0, bufferSize: 4096, format: nil) { _, _ in }
        try engine.start()
        isRecording = true
    }

    func stop() async {
        engine.stop()
        engine.inputNode.removeTap(onBus: 0)
        isRecording = false
        lastTranscript = (try? await transcriber.transcribe()) ?? ""
    }
}
