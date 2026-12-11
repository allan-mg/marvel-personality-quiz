import SwiftUI

struct ContentView: View {

    @StateObject private var quizManager = QuizManager()

    var body: some View {

        VStack(spacing: 20) {

            Text("MARVEL")
                .font(.system(size: 48, weight: .black))
                .foregroundColor(.white)
                .padding(.horizontal, 16)
                .padding(.vertical, 4)
                .background(Color.red)

            Text("PERSONALITY QUIZ")
                .font(.headline)
                .tracking(4)
                .foregroundColor(.gray)

            if quizManager.isFinished,
               let character = quizManager.result {

                ResultView(
                    character: character,
                    onRestart: {
                        quizManager.restartQuiz()
                    }
                )

            } else if let question = quizManager.currentQuestion {

                QuestionView(
                    question: question,
                    questionNumber: quizManager.currentQuestionIndex + 1,
                    totalQuestions: quizManager.questions.count,
                    onAnswerSelected: { answer in
                        quizManager.selectAnswer(answer)
                    }
                )
            }

            Spacer(minLength: 0)

            Text("Proyecto académico | UVEG")
                .font(.caption)
                .foregroundColor(.gray)
        }
        .padding(20)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            Color(red: 0.06, green: 0.06, blue: 0.06)
                .ignoresSafeArea()
        )
    }
}