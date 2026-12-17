import AppKit
import SwiftUI

struct MenuBarView: View {
    @ObservedObject var recorder: Recorder

    var body: some View {
        Button(recorder.isRecording ? "Stop" : "Start dictation") {
            Task { recorder.isRecording ? await recorder.stop() : try? recorder.start() }
        }
        Button("Copy last transcript") {
            NSPasteboard.general.clearContents()
            NSPasteboard.general.setString(recorder.lastTranscript, forType: .string)
        }
        .disabled(recorder.lastTranscript.isEmpty)
        Divider()
        SettingsLink()
        Button("Quit") { NSApp.terminate(nil) }
    }
}
