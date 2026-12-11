import SwiftUI

struct QuestionView: View {

    let question: Question
    let questionNumber: Int
    let totalQuestions: Int

    let onAnswerSelected: (Answer) -> Void

    var body: some View {

        ScrollView {

            VStack(alignment: .leading, spacing: 20) {

                HStack {

                    Text("Pregunta \(questionNumber) de \(totalQuestions)")
                        .font(.subheadline)
                        .foregroundColor(.gray)

                    Spacer()

                    Text("\(questionNumber * 100 / totalQuestions)%")
                        .font(.subheadline)
                        .foregroundColor(.red)
                }

                ProgressView(
                    value: Double(questionNumber),
                    total: Double(totalQuestions)
                )
                .tint(.red)

                Text(question.text)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.vertical, 10)

                ForEach(question.answers) { answer in

                    Button {

                        onAnswerSelected(answer)

                    } label: {

                        HStack {

                            Text(answer.text)
                                .font(.body)
                                .multilineTextAlignment(.leading)

                            Spacer()

                            Image(systemName: "chevron.right")
                                .foregroundColor(.red)
                        }
                        .foregroundColor(.white)
                        .padding(18)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            Color(red: 0.14, green: 0.14, blue: 0.14)
                        )
                        .cornerRadius(12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                        )
                    }
                    .buttonStyle(.plain)
                }

                Text("Selecciona una sola respuesta para continuar.")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
        }
    }
}