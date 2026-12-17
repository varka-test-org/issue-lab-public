import AppKit

final class HotkeyMonitor {
    private var monitor: Any?

    /// Calls onDown when the hotkey is pressed and onUp when it is released.
    func start(onDown: @escaping () -> Void, onUp: @escaping () -> Void) {
        monitor = NSEvent.addGlobalMonitorForEvents(matching: .flagsChanged) { event in
            event.modifierFlags.contains(.function) ? onDown() : onUp()
        }
    }
}
