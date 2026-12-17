import SwiftUI

@main
struct DictateApp: App {
    @StateObject private var recorder = Recorder()

    var body: some Scene {
        MenuBarExtra("Dictate", systemImage: recorder.isRecording ? "mic.fill" : "mic") {
            MenuBarView(recorder: recorder)
        }
    }
}
