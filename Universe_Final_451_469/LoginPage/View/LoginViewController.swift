import UIKit

class LoginViewController: UIViewController {
    
    
    public static func initStoryboard() -> LoginViewController? {
        let storyboard = UIStoryboard(name: "LoginView", bundle: .main)
        return storyboard.instantiateViewController(withIdentifier: "LoginView") as? LoginViewController
    }
    
    // MARK: - Outlets
    // ช่องสำหรับอีเมลและรหัสผ่าน รวมถึงปุ่มล็อกอิน
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    @IBOutlet weak var loginButton: UIButton!
    
    
    // MARK: - Properties
    // ViewModel สำหรับจัดการข้อมูลและการทำงานของหน้าล็อกอิน
    private var viewModel = LoginViewModel()
    
    
    // MARK: - Lifecycle Methods
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    // MARK: - UI Setup
    private func setupUI() {
        loginButton.layer.cornerRadius = 10
    }
    
    // MARK: - Action Methods
    @IBAction func loginButtonTapped(_ sender: UIButton) {
        
        
        // ผูกข้อมูลจาก TextField กับ ViewModel
        viewModel.email = emailTextField.text ?? ""
        viewModel.password = passwordTextField.text ?? ""
        
        // เรียกใช้งานการล็อกอิน
        viewModel.login { [weak self] success in
            DispatchQueue.main.async {
                if success {
                    self?.navigateToHomePage() // ถ้าสำเร็จ ให้ไปยังหน้าหลัก
                } else {
                    self?.showErrorAlert(message: self?.viewModel.errorMessage ?? "An unknown error occurred.")
                }
            }
        }
    }
    
    // MARK: - Navigation
    private func navigateToHomePage() {
        guard let window = UIApplication.shared.windows.first else { return }
        window.rootViewController = UserTabbarController() // เปลี่ยน rootViewController เป็น UserTabbarController
    }
    
    // MARK: - Helper Methods
    private func showErrorAlert(message: String) {
        let alert = UIAlertController(title: "Login Failed", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true, completion: nil)
    }
    
    @IBAction func goToSignup(_ sender: UIButton) {
        // โหลด SignupView storyboard
        let storyboard = UIStoryboard(name: "SignupView", bundle: .main) 
        guard let signupVC = storyboard.instantiateViewController(withIdentifier: "SignupView") as? SignUpViewController else {
            print("Error: Could not instantiate SignupViewController")
            return
        }
        // นำทางไปยังหน้าสมัครสมาชิก
        if let navigationController = self.navigationController {
            navigationController.pushViewController(signupVC, animated: true)
        } else {
            print("Error: Navigation Controller ไม่ได้ถูกตั้งค่า")
            // หรือใช้ present แทน
            self.present(signupVC, animated: true, completion: nil)
        }
    }
    
}


