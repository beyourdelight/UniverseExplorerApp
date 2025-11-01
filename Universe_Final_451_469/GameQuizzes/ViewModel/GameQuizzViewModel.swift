

import UIKit
import FirebaseFirestore


class QuizViewModel {
    private(set) var questions: [Question] = []
    private(set) var currentQuestionIndex: Int = 0
    private(set) var score: Int = 0

    var currentQuestion: Question? {
        guard currentQuestionIndex < questions.count else { return nil }
        return questions[currentQuestionIndex]
    }

    var totalQuestions: Int {
        return questions.count
    }

    var isQuizFinished: Bool {
        return currentQuestionIndex >= questions.count
    }

    func fetchQuestions(completion: @escaping () -> Void) {
        // Assume Firestore fetching logic works correctly
        Firestore.firestore().collection("IntermediateLvQuizz").getDocuments { snapshot, error in
            if let error = error {
                print("Error fetching questions: \(error)")
                completion()
                return
            }

            guard let documents = snapshot?.documents else {
                completion()
                return
            }

            self.questions = documents.compactMap { doc in
                guard
                    let questionText = doc["question"] as? String,
                    let choice1 = doc["choice1"] as? String,
                    let choice2 = doc["choice2"] as? String,
                    let choice3 = doc["choice3"] as? String,
                    let choice4 = doc["choice4"] as? String,
                    let answer = doc["answer"] as? String
                else {
                    return nil
                }

                return Question(questionText: questionText,
                                choices: [choice1, choice2, choice3, choice4],
                                correctAnswer: answer)
            }
            completion()
        }
    }

    func checkAnswer(selectedAnswer: String) -> Bool {
        guard let currentQuestion = currentQuestion else { return false }
        let isCorrect = currentQuestion.correctAnswer == selectedAnswer
        if isCorrect {
            score += 1
        }
        return isCorrect
    }

    func nextQuestion() {
        currentQuestionIndex += 1
    }

    func resetQuiz() {
        currentQuestionIndex = 0
        score = 0
    }
}
