//import XCTest
//
//class ScreenRecordingUITests: XCTestCase {
//    
//    let app = XCUIApplication()
//
//    override func setUp() {
//        super.setUp()
//        continueAfterFailure = false
//        app.launch()
//    }
//
//    func testStartAndStopRecording() {
//        let startButton = app.buttons["Start Recording"]
//        XCTAssertTrue(startButton.exists)
//        startButton.tap()
//
//        // 녹화 시간 동안 대기
//        sleep(10)  // 원하는 녹화 시간으로 수정
//
//        let stopButton = app.buttons["Stop Recording"]
//        XCTAssertTrue(stopButton.exists)
//        stopButton.tap()
//    }
//}
