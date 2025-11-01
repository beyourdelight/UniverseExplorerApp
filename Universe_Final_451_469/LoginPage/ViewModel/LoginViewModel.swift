import Foundation

class LoginViewModel {
    var email: String = ""
    var password: String = ""
    var errorMessage: String?

    func login(completion: @escaping (Bool) -> Void) {
        FirebaseAuthService.shared.signIn(email: email, password: password) { result in
            switch result {
            case .success(_):
                completion(true)
            case .failure(let error):
                self.errorMessage = error.localizedDescription
                completion(false)
            }
        }
    }
}
