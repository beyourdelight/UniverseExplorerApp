//
//  FirebaseAuthService.swift
//  Universe_Final_451_469
//
//  Created by Supaporn Khawsaart on 5/12/2567 BE.
//

import FirebaseAuth

class FirebaseAuthService {
    static let shared = FirebaseAuthService()
    
    private init() {}
    
    func signUp(email: String, password: String, completion: @escaping (Result<AuthDataResult, Error>) -> Void) {
        Auth.auth().createUser(withEmail: email, password: password) { authResult, error in
            if let error = error {
                completion(.failure(error))
            } else if let authResult = authResult {
                completion(.success(authResult)) //คืนค่าผลลัพธ์เป็น .success(authResult) โดย authResult จะเก็บข้อมูลของผู้ใช้ที่ลงทะเบียน
            }
        }
    }
    
    func signIn(email: String, password: String, completion: @escaping (Result<AuthDataResult, Error>) -> Void) {
        Auth.auth().signIn(withEmail: email, password: password) { authResult, error in
            if let error = error {
                completion(.failure(error))
            } else if let authResult = authResult {
                completion(.success(authResult))
            }
        }
    }
    
    func logout(completion: @escaping (Result<Void, Error>) -> Void) {
        do {
            try Auth.auth().signOut()
            completion(.success(()))
        } catch let error {
            completion(.failure(error))
        }
    }
    
    func getCurrentUserEmail() -> String? { //ดึงอีเมลของผู้ใช้ที่เข้าสู่ระบบอยู่ในปัจจุบัน
        return Auth.auth().currentUser?.email
    }
    
}


