import AppKit

final class HotkeyMonitor {
    private var monitor: Any?

    /// Toggles dictation on each press of the hotkey.
    func start(onPress: @escaping () -> Void) {
        monitor = NSEvent.addGlobalMonitorForEvents(matching: .flagsChanged) { event in
            if event.modifierFlags.contains(.function) { onPress() }
        }
    }
}
