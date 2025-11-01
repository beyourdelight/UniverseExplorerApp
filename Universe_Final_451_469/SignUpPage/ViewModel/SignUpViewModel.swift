//
//  SignUpViewModel.swift
//  Universe_Final_451_469
//
//  Created by Supaporn Khawsaart on 5/12/2567 BE.
//

import Foundation

class SignUpViewModel: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    @Published var errorMessage: String?

    func signUp(completion: @escaping (Bool) -> Void) {
        FirebaseAuthService.shared.signUp(email: email, password: password) { result in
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

