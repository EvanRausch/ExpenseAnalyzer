import XCTest

/// Takes the pictures of docs/tutorial.md from made-up data. Run it with
/// `ios/make_tutorial_screenshots.sh`; without `TEST_RUNNER_SCREENSHOT_DIR` it is skipped.
final class TutorialScreenshots: XCTestCase {
  private var app: XCUIApplication!
  private var dataFolder = ""
  private var folder = URL(fileURLWithPath: "/")

  override func setUpWithError() throws {
    continueAfterFailure = false
    // xcodebuild hands TEST_RUNNER_X to the test as X; accept either spelling
    let environment = ProcessInfo.processInfo.environment
    func value(_ name: String) -> String? {
      environment[name] ?? environment["TEST_RUNNER_" + name]
    }
    guard let data = value("DATA_FOLDER"), let shots = value("SCREENSHOT_DIR") else {
      throw XCTSkip(
        "Set TEST_RUNNER_DATA_FOLDER and TEST_RUNNER_SCREENSHOT_DIR to take the pictures")
    }
    dataFolder = data
    folder = URL(fileURLWithPath: shots)
  }

  @MainActor
  func testSignIn() {
    launch(signedOut: true)
    XCTAssert(app.navigationBars["Sign In"].waitForExistence(timeout: 20))
    snap("sign-in")
    app.buttons["Create Account"].tap()
    XCTAssert(app.buttons["Back to Sign In"].waitForExistence(timeout: 5))
    snap("create-account")
  }

  @MainActor
  func testSummary() {
    launch()
    app.buttons["Map"].tap()
    snap("summary-map")
    app.buttons["Bubbles"].tap()
    sleep(2)  // the bubbles settle into place
    snap("summary-bubbles")
    app.buttons["Map"].tap()

    let tile = chart("Supermarkets")
    XCTAssert(tile.waitForExistence(timeout: 5))
    tile.pinch(withScale: 1.6, velocity: 0.5)
    XCTAssert(app.buttons["Reset zoom"].waitForExistence(timeout: 3))
    snap("summary-zoomed")
    app.buttons["Reset zoom"].tap()

    app.buttons["All dates"].tap()
    snap("filter-dates")
    app.buttons["Year"].tap()
    app.buttons["2026"].tap()
    XCTAssert(app.buttons["2026"].waitForExistence(timeout: 5))
    app.buttons["All"].tap()
    snap("filter-account")
    app.buttons["Credit"].tap()
    snap("summary-filtered")

    row("Transportation").swipeLeft()
    snap("summary-hide")
    app.buttons["Hide"].tap()
    app.navigationBars.buttons["Shown Categories"].tap()
    snap("shown-categories")
    app.buttons["Fuel & gas stations"].tap()
  }

  @MainActor
  func testDrillDown() {
    launch()
    row("Food & drink").tap()
    XCTAssert(row("Supermarkets & grocery stores").exists)
    snap("group")
    row("Supermarkets & grocery stores").tap()
    XCTAssert(row("Maple Market").exists)
    snap("category")
    row("Maple Market").tap()
    XCTAssert(app.navigationBars.buttons["Sort"].waitForExistence(timeout: 5))
    snap("merchant")
    app.navigationBars.buttons["Sort"].tap()
    XCTAssert(app.buttons["Oldest first"].waitForExistence(timeout: 5))
    snap("sort")
    app.buttons["Newest first"].tap()

    app.navigationBars.buttons["Statistics"].tap()
    XCTAssert(app.staticTexts["Monthly average"].waitForExistence(timeout: 5))
    snapScrolling("merchant-stats", pages: 3)
  }

  @MainActor
  func testTransactionDetail() {
    launch()
    app.tabBars.buttons["Transactions"].tap()
    search("Luna")
    row("Luna Pizzeria").tap()
    app.collectionViews.buttons.element(boundBy: 0).tap()
    XCTAssert(app.navigationBars["Transaction"].waitForExistence(timeout: 5))
    snap("detail")
    app.buttons.matching(NSPredicate(format: "label BEGINSWITH 'Category'")).firstMatch.tap()
    snap("detail-category")
    app.buttons.matching(NSPredicate(format: "label CONTAINS 'Fast food'")).firstMatch.tap()
    app.swipeUp()
    snap("detail-bottom")
  }

  @MainActor
  func testRefundsAndTransfers() {
    launch()
    app.tabBars.buttons["Transactions"].tap()
    search("Simons")
    row("Simons").tap()
    XCTAssert(app.navigationBars["Simons"].waitForExistence(timeout: 5))
    snap("refund")

    launch()
    app.tabBars.buttons["Transactions"].tap()
    row("Transfers to people").tap()
    XCTAssert(row("Alex Martin").exists)
    snap("transfers")
    row("Alex Martin").tap()
    app.collectionViews.buttons.element(boundBy: 0).tap()
    XCTAssert(app.navigationBars["Transaction"].waitForExistence(timeout: 5))
    snap("transfer-detail")
  }

  @MainActor
  func testSearch() {
    launch()
    app.tabBars.buttons["Transactions"].tap()
    snap("transactions-tab")
    search("Supermarkets")
    snap("search-category")
    search("Luna")
    snap("search-merchant")
    search("MAPLE MARKET 3")
    snap("search-transaction")
  }

  @MainActor
  func testStatistics() {
    launch()
    app.tabBars.buttons["Statistics"].tap()
    XCTAssert(app.staticTexts["Total expenses"].waitForExistence(timeout: 5))
    snapScrolling("statistics", pages: 5)
  }

  @MainActor
  func testIncome() {
    launch()
    app.tabBars.buttons["Income"].tap()
    XCTAssert(app.staticTexts["Possible regular income"].waitForExistence(timeout: 5))
    snap("income")
    row("Canada Revenue Agency").swipeLeft()
    snap("income-official")
    app.buttons["Official"].tap()
    row("Acme Corp").tap()
    app.navigationBars.buttons["Statistics"].tap()
    XCTAssert(app.staticTexts["Payments"].waitForExistence(timeout: 5))
    snap("income-stats")
  }

  @MainActor
  func testTrashAndSync() {
    launch()
    app.tabBars.buttons["Trash"].tap()
    XCTAssert(row("Gadget Depot").exists)
    row("Gadget Depot").swipeLeft()
    snap("trash")
    app.buttons["Restore"].tap()

    app.buttons["syncMenu"].tap()
    XCTAssert(app.buttons["Connect a Bank…"].waitForExistence(timeout: 5))
    snap("sync-menu")
  }

  // MARK: Helpers

  @MainActor
  private func launch(signedOut: Bool = false) {
    app = XCUIApplication()
    // Not -summaryChart or -hiddenCategories: launch arguments would stop the taps from changing
    // them. The script starts from a fresh install instead.
    app.launchArguments = ["-dataFolder", dataFolder]
    if signedOut { app.launchArguments += ["-signedOut", "YES"] }
    app.launch()
    if !signedOut {
      XCTAssert(app.navigationBars["Summary"].waitForExistence(timeout: 20))
    }
  }

  private func chart(_ prefix: String) -> XCUIElement {
    app.descendants(matching: .any).matching(
      NSPredicate(format: "identifier == 'chart' AND label BEGINSWITH %@", prefix)
    ).firstMatch
  }

  /// A list row showing `text` (not a tile or bubble of the charts), scrolling down to it.
  private func row(_ text: String) -> XCUIElement {
    let row = app.collectionViews.buttons.matching(
      NSPredicate(format: "label CONTAINS %@ AND identifier != 'chart'", text)
    ).firstMatch
    var scrolls = 0
    while !row.waitForExistence(timeout: scrolls == 0 ? 5 : 1) && scrolls < 12 {
      let from = app.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.75))
      from.press(
        forDuration: 0.05,
        thenDragTo: app.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.45)))
      scrolls += 1
    }
    return row
  }

  @MainActor
  private func search(_ text: String) {
    let field = app.searchFields.firstMatch
    XCTAssert(field.waitForExistence(timeout: 5))
    field.tap()
    let previous = (field.value as? String) ?? ""
    if !previous.isEmpty && previous != "Search transactions" {
      field.typeText(String(repeating: XCUIKeyboardKey.delete.rawValue, count: previous.count))
    }
    if !text.isEmpty { field.typeText(text) }
    app.keyboards.buttons["Search"].tap()
  }

  private func snap(_ name: String) {
    sleep(1)  // let animations settle
    try? XCUIScreen.main.screenshot().pngRepresentation.write(
      to: folder.appendingPathComponent("\(name).png"))
  }

  private func snapScrolling(_ name: String, pages: Int) {
    for page in 1...pages {
      snap("\(name)-\(page)")
      app.swipeUp()
    }
  }
}
