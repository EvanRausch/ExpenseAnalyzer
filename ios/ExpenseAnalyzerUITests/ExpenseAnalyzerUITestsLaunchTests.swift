//
//  ExpenseAnalyzerUITestsLaunchTests.swift
//  ExpenseAnalyzerUITests
//
//  Created by Evan Rausch-Larouche on 2026-11-21.
//

import XCTest

final class ExpenseAnalyzerUITestsLaunchTests: XCTestCase {

    override class var runsForEachTargetApplicationUIConfiguration: Bool {
        true
    }

    @MainActor
    func testAccountScreenNavigation() {
        let app = XCUIApplication()
        app.launch()

        XCTAssertTrue(app.textFields["email"].waitForExistence(timeout: 10))
        app.buttons["Create Account"].tap()
        XCTAssertTrue(app.secureTextFields["Confirm password"].exists)
        app.buttons["Back to Sign In"].tap()
        app.buttons["Forgot Password?"].tap()
        XCTAssertTrue(app.buttons["Send Reset Email"].exists)
        app.buttons["Back to Sign In"].tap()
        if !app.buttons["Use an existing token"].exists { app.swipeUp() }
        app.buttons["Use an existing token"].tap()
        XCTAssertTrue(app.secureTextFields["token"].exists)
    }

    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    @MainActor
    func testLaunch() throws {
        let app = XCUIApplication()
        app.launch()

        // Insert steps here to perform after app launch but before taking a screenshot,
        // such as logging into a test account or navigating somewhere in the app

        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = "Launch Screen"
        attachment.lifetime = .keepAlways
        add(attachment)
    }
}
