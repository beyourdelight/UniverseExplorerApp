//
//  ProfileViewController.swift
//  Universe_Final_451_469
//
//  Created by Chutikarn R. on 6/12/2567 BE.
//

import Foundation
import FirebaseAuth
import UIKit

class ProfileViewController: UIViewController {
    // MARK: - Static Initializer
        /// ฟังก์ชันสำหรับโหลด `ProfileViewController` จาก Storyboard
    public static func initStoryboard() -> ProfileViewController? {
        let storyboard = UIStoryboard(name: "ProfileView", bundle: .main)
        return storyboard.instantiateViewController(withIdentifier: "ProfileView") as? ProfileViewController
    }
    
    // MARK: - Properties
    
    private let viewModel = ProfileViewModel() // ViewModel ที่ใช้สำหรับเชื่อมโยงกับข้อมูลผู้ใช้
    
    // MARK: - Lifecycle Methods
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // ผูก Callback กับ ViewModel
        bindViewModel()
        viewModel.fetchUserEmail()
        setupBindings()
        fetchAndDisplayUserEmail()
        print("emailLabel exists: \(showEmailLabel != nil)")
        
        
        // ทำให้ View สีดำมีมุมโค้ง
        backgroundView.layer.cornerRadius = 10 // ใส่ค่าตามที่ต้องการ เช่น 10
        backgroundView.layer.masksToBounds = true // เพื่อให้มุมโค้งมีผล

           // ทำให้ Label มีมุมโค้ง
        showEmailLabel.layer.cornerRadius = 8 // ใส่ค่าตามที่ต้องการ เช่น 8
        showEmailLabel.layer.masksToBounds = true

        
    }
    // MARK: - Outlets
    @IBOutlet weak var showEmailLabel: UILabel!// Label สำหรับแสดงอีเมลผู้ใช้
    @IBOutlet weak var backgroundView: UIView! // View สำหรับแสดงพื้นหลัง
    
    
    @IBAction func onTapLogoutButton(_ sender: Any) {
        
        viewModel.logout()
        
        transitionToLoginScreen()
    }
    
    
    //LogOut
    private func bindViewModel() {
        viewModel.onLogoutSuccess = { [weak self] in
            DispatchQueue.main.async {
                self?.transitionToLoginScreen()
            }
        }
        
        viewModel.onLogoutFailure = { [weak self] errorMessage in
            DispatchQueue.main.async {
                self?.showErrorAlert(message: errorMessage)
            }
        }
    }
    
    
    @objc private func logoutTapped() {
        viewModel.logout()
    }
    
   
    private func transitionToLoginScreen() {
        let storyboard = UIStoryboard(name: "LoginView", bundle: .main) // เปลี่ยน "Main" เป็นชื่อ storyboard
        guard let LoginViewController = storyboard.instantiateViewController(withIdentifier: "LoginView") as? LoginViewController else {
            print("Error: Could not instantiate LoginViewController")
            return
        }
        LoginViewController.modalPresentationStyle = .fullScreen
        present(LoginViewController, animated: true, completion: nil)
    }
    
    private func showErrorAlert(message: String) {
        let alert = UIAlertController(title: "Logout Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
    
 
    private func setupBindings() {
        viewModel.onUserProfileUpdated = { [weak self] in
            DispatchQueue.main.async {
                guard let self = self else { return }
                if let email = self.viewModel.userProfile?.email {
                    print("Updating UILabel with email: \(email)") // Debug
                    self.showEmailLabel.text = email
                    self.showEmailLabel.setNeedsLayout()
                    self.showEmailLabel.layoutIfNeeded()
                            
                }
            }
        }
    }
    private func fetchUserData() {
            viewModel.fetchUserEmail()
        }

    
    private func updateUI() {
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            if let email = self.viewModel.userProfile?.email {
                print("Updating UILabel with email: \(email)") // Debug
                self.showEmailLabel.text = email
            } else {
                print("No email available to update UILabel")
            }
        }
    }
    private func fetchAndDisplayUserEmail() {
            if let currentUser = Auth.auth().currentUser {
                let email = currentUser.email ?? "No Email Found"
                showEmailLabel.text = email // อัปเดต UI
                print("Fetched email: \(email)") // ตรวจสอบใน Console
            } else {
                showEmailLabel.text = "No User Logged In"
                print("No user is logged in")
            }
        }


}
