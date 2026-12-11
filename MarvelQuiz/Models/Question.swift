import Foundation

struct Answer: Identifiable {
    let id = UUID()
    let text: String
    let character: MarvelCharacter
}

struct Question: Identifiable {
    let id = UUID()
    let text: String
    let answers: [Answer]
}