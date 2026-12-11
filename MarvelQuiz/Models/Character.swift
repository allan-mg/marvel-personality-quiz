import Foundation

enum MarvelCharacter: String, CaseIterable {
    case ironMan = "Iron Man"
    case captainAmerica = "Capitán América"
    case thor = "Thor"
    case spiderMan = "Spider-Man"

    var description: String {
        switch self {
        case .ironMan:
            return "Eres inteligente, creativo y estratégico. Te gusta resolver problemas utilizando tu ingenio."

        case .captainAmerica:
            return "Eres responsable, leal y un líder natural. Siempre buscas hacer lo correcto."

        case .thor:
            return "Eres valiente, determinado y protector. No temes enfrentarte a grandes desafíos."

        case .spiderMan:
            return "Eres ingenioso, empático y divertido. Te preocupas por los demás y buscas ayudarlos."
        }
    }

    var symbol: String {
        switch self {
        case .ironMan:
            return "gearshape.fill"
        case .captainAmerica:
            return "shield.fill"
        case .thor:
            return "bolt.fill"
        case .spiderMan:
            return "ant.fill"
        }
    }
}