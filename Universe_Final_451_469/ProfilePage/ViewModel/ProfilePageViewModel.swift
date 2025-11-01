//
//  ProfilePageViewModel.swift
//  Universe_Final_451_469
//
//  Created by Chutikarn R. on 6/12/2567 BE.
//

import Foundation
import FirebaseAuth
//ดึงข้อมูลจาก Model (FirebaseAuthService)
//ใช้ Callback (onLogoutSuccess และ onLogoutFailure) เพื่อแจ้ง View เมื่อเปลี่ยนสถานะ

class ProfileViewModel {
    var onLogoutSuccess: (() -> Void)?
    var onLogoutFailure: ((String) -> Void)?

    func logout() {
        FirebaseAuthService.shared.logout { [weak self] result in
            switch result {
            case .success:
                self?.onLogoutSuccess?()
            case .failure(let error):
                self?.onLogoutFailure?(error.localizedDescription)
            }
        }
    }
    // Property สำหรับเก็บ email
       private(set) var userProfile: ProfilePageModel?
       
       // Closure สำหรับแจ้งเตือน UI ว่าข้อมูลเปลี่ยน
       var onUserProfileUpdated: (() -> Void)?
    
 

       
       // ฟังก์ชันดึงข้อมูล email
    func fetchUserEmail() {
        if let currentUser = Auth.auth().currentUser {
            let email = currentUser.email ?? "No Email Found"
            print("Fetched email: \(email)") // ตรวจสอบค่าที่ได้
            self.userProfile = ProfilePageModel(email: email)
            
            onUserProfileUpdated?()
        } else {
            print("No user is logged in")
        }
    }
}

