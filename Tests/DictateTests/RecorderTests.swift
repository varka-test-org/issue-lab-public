import XCTest
@testable import Dictate

final class RecorderTests: XCTestCase {
    func testStartsIdle() {
        XCTAssertFalse(Recorder().isRecording)
    }
}
