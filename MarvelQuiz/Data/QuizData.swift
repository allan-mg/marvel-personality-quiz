import Foundation

struct QuizData {

    static let questions: [Question] = [

        Question(
            text: "¿Cómo enfrentas un problema difícil?",
            answers: [
                Answer(text: "Busco una solución tecnológica.", character: .ironMan),
                Answer(text: "Organizo y apoyo a mi equipo.", character: .captainAmerica),
                Answer(text: "Lo enfrento con valentía.", character: .thor),
                Answer(text: "Improviso una solución creativa.", character: .spiderMan)
            ]
        ),

        Question(
            text: "¿Cuál consideras que es tu mayor fortaleza?",
            answers: [
                Answer(text: "Mi inteligencia.", character: .ironMan),
                Answer(text: "Mi responsabilidad.", character: .captainAmerica),
                Answer(text: "Mi valentía.", character: .thor),
                Answer(text: "Mi empatía.", character: .spiderMan)
            ]
        ),

        Question(
            text: "¿Qué harías en tu tiempo libre?",
            answers: [
                Answer(text: "Crear nuevos inventos.", character: .ironMan),
                Answer(text: "Entrenar y ayudar a otros.", character: .captainAmerica),
                Answer(text: "Explorar lugares desconocidos.", character: .thor),
                Answer(text: "Salir con mis amigos.", character: .spiderMan)
            ]
        ),

        Question(
            text: "¿Qué cualidad valoras más en una persona?",
            answers: [
                Answer(text: "La creatividad.", character: .ironMan),
                Answer(text: "La lealtad.", character: .captainAmerica),
                Answer(text: "El coraje.", character: .thor),
                Answer(text: "La bondad.", character: .spiderMan)
            ]
        ),

        Question(
            text: "¿Qué tipo de superpoder elegirías?",
            answers: [
                Answer(text: "Una armadura tecnológica.", character: .ironMan),
                Answer(text: "Fuerza y resistencia mejoradas.", character: .captainAmerica),
                Answer(text: "Controlar los rayos.", character: .thor),
                Answer(text: "Agilidad y sentido arácnido.", character: .spiderMan)
            ]
        )
    ]
}