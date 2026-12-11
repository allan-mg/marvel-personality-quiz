import SwiftUI

struct ResultView: View {

    let character: MarvelCharacter
    let onRestart: () -> Void

    var characterColor: Color {

        switch character {

        case .ironMan:
            return .red

        case .captainAmerica:
            return .blue

        case .thor:
            return .yellow

        case .spiderMan:
            return .red
        }
    }

    var body: some View {

        ScrollView {

            VStack(spacing: 24) {

                Text("¡CUESTIONARIO COMPLETADO!")
                    .font(.caption)
                    .fontWeight(.bold)
                    .tracking(2)
                    .foregroundColor(.gray)

                Text("Tu personaje es...")
                    .font(.title2)
                    .foregroundColor(.white)

                ZStack {

                    Circle()
                        .fill(characterColor.opacity(0.15))
                        .frame(width: 170, height: 170)

                    Circle()
                        .stroke(characterColor, lineWidth: 3)
                        .frame(width: 170, height: 170)

                    Image(systemName: character.symbol)
                        .font(.system(size: 75))
                        .foregroundColor(characterColor)
                }

                Text(character.rawValue)
                    .font(.system(size: 36, weight: .black))
                    .foregroundColor(characterColor)
                    .multilineTextAlignment(.center)

                Text(character.description)
                    .font(.body)
                    .multilineTextAlignment(.center)
                    .foregroundColor(.white)
                    .lineSpacing(5)
                    .padding(20)
                    .frame(maxWidth: .infinity)
                    .background(Color.white.opacity(0.08))
                    .cornerRadius(16)

                Button {

                    onRestart()

                } label: {

                    HStack {

                        Image(systemName: "arrow.clockwise")

                        Text("Volver a jugar")
                            .fontWeight(.bold)
                    }
                    .foregroundColor(.white)
                    .padding(18)
                    .frame(maxWidth: .infinity)
                    .background(Color.red)
                    .cornerRadius(12)
                }
                .buttonStyle(.plain)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 10)
        }
    }
}