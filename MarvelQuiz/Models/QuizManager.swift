import Foundation
import Combine

class QuizManager: ObservableObject {

    let questions = QuizData.questions

    @Published private(set) var currentQuestionIndex = 0
    @Published private(set) var isFinished = false
    @Published private(set) var result: MarvelCharacter? = nil

    private var scores: [MarvelCharacter: Int] = [:]

    var currentQuestion: Question? {
        guard currentQuestionIndex < questions.count else {
            return nil
        }

        return questions[currentQuestionIndex]
    }

    func selectAnswer(_ answer: Answer) {

        guard !isFinished,
              let question = currentQuestion,
              question.answers.contains(where: { $0.id == answer.id }) else {
            return
        }

        scores[answer.character, default: 0] += 1

        currentQuestionIndex += 1

        if currentQuestionIndex >= questions.count {
            calculateResult()
            isFinished = true
        }
    }

    private func calculateResult() {

        var winner = MarvelCharacter.ironMan
        var highestScore = -1

        for character in MarvelCharacter.allCases {

            let score = scores[character, default: 0]

            if score > highestScore {
                highestScore = score
                winner = character
            }
        }

        result = winner
    }

    func restartQuiz() {
        currentQuestionIndex = 0
        isFinished = false
        result = nil
        scores.removeAll()
    }
}