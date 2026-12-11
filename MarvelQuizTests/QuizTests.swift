import XCTest
@testable import MarvelQuiz

final class QuizTests: XCTestCase {

    func testQuizHasFiveQuestions() {

        let quiz = QuizManager()

        XCTAssertEqual(quiz.questions.count, 5)
    }

    func testEachQuestionHasFourAnswers() {

        let quiz = QuizManager()

        for question in quiz.questions {
            XCTAssertEqual(question.answers.count, 4)
        }
    }

    func testAnswerAdvancesQuestion() throws {

        let quiz = QuizManager()

        let answer = try XCTUnwrap(
            quiz.currentQuestion?.answers.first
        )

        quiz.selectAnswer(answer)

        XCTAssertEqual(quiz.currentQuestionIndex, 1)
    }

    func testCannotRepeatPreviousAnswer() throws {

        let quiz = QuizManager()

        let answer = try XCTUnwrap(
            quiz.currentQuestion?.answers.first
        )

        quiz.selectAnswer(answer)
        quiz.selectAnswer(answer)

        XCTAssertEqual(quiz.currentQuestionIndex, 1)
    }

    func testAllCharactersCanWin() throws {

        for character in MarvelCharacter.allCases {

            let quiz = QuizManager()

            for _ in 0..<5 {

                let answer = try XCTUnwrap(
                    quiz.currentQuestion?.answers.first {
                        $0.character == character
                    }
                )

                quiz.selectAnswer(answer)
            }

            XCTAssertTrue(quiz.isFinished)
            XCTAssertEqual(quiz.result, character)
            XCTAssertNil(quiz.currentQuestion)
        }
    }

    func testTieResult() throws {

        let quiz = QuizManager()

        let selections: [MarvelCharacter] = [
            .ironMan,
            .captainAmerica,
            .ironMan,
            .captainAmerica,
            .thor
        ]

        for character in selections {

            let answer = try XCTUnwrap(
                quiz.currentQuestion?.answers.first {
                    $0.character == character
                }
            )

            quiz.selectAnswer(answer)
        }

        XCTAssertEqual(quiz.result, .ironMan)
    }

    func testRestartQuiz() throws {

        let quiz = QuizManager()

        for _ in 0..<5 {

            let answer = try XCTUnwrap(
                quiz.currentQuestion?.answers.first
            )

            quiz.selectAnswer(answer)
        }

        quiz.restartQuiz()

        XCTAssertEqual(quiz.currentQuestionIndex, 0)
        XCTAssertFalse(quiz.isFinished)
        XCTAssertNil(quiz.result)
        XCTAssertNotNil(quiz.currentQuestion)
    }
}