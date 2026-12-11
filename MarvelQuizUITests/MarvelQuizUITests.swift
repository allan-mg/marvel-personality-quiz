import XCTest

final class MarvelQuizUITests: XCTestCase {

    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    func testCompleteQuiz() throws {

        let app = XCUIApplication()
        app.launch()

        let answers = [
            "Busco una solución tecnológica.",
            "Mi inteligencia.",
            "Crear nuevos inventos.",
            "La creatividad.",
            "Una armadura tecnológica."
        ]

        for (index, answer) in answers.enumerated() {

            let questionLabel = app.staticTexts[
                "Pregunta \(index + 1) de 5"
            ]

            XCTAssertTrue(
                questionLabel.waitForExistence(timeout: 10)
            )

            let button = app.buttons[answer]

            XCTAssertTrue(
                button.waitForExistence(timeout: 10)
            )

            takeScreenshot(
                name: "Pregunta_\(index + 1)"
            )

            button.tap()
        }

        XCTAssertTrue(
            app.staticTexts["Iron Man"]
                .waitForExistence(timeout: 10)
        )

        takeScreenshot(name: "Resultado_Iron_Man")

        app.buttons["Volver a jugar"].tap()

        XCTAssertTrue(
            app.staticTexts["Pregunta 1 de 5"]
                .waitForExistence(timeout: 10)
        )
    }

    private func takeScreenshot(name: String) {

        let screenshot = XCUIScreen.main.screenshot()

        let attachment = XCTAttachment(
            screenshot: screenshot
        )

        attachment.name = name
        attachment.lifetime = .keepAlways

        add(attachment)
    }
}