import UIKit
class SignUpViewController: UIViewController {
    
    public static func initStoryboard() -> SignUpViewController? {
        let storyboard = UIStoryboard(name: "SignupView", bundle: .main)
        return storyboard.instantiateViewController(withIdentifier: "SignupView") as? SignUpViewController
    }
    
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    @IBOutlet weak var signUpButton: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    
    
    
    @IBAction func signUpButtonTapped(_ sender: UIButton) {
        let email = emailTextField.text ?? ""
        let password = passwordTextField.text ?? ""
        
        FirebaseAuthService.shared.signUp(email: email, password: password) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(_):
                    guard let window = UIApplication.shared.windows.first else { return }
                    window.rootViewController = UserTabbarController()
                case .failure(let error):
                    self?.showErrorAlert(message: error.localizedDescription)
                }
            }
        }
    }
    
    
    private func showSuccessAlert() {
        let alert = UIAlertController(title: "Sign Up Successful", message: "Your account has been created!", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: { _ in
            self.dismiss(animated: true, completion: nil)
        }))
        present(alert, animated: true, completion: nil)
    }
    
    private func showErrorAlert(message: String) {
        let alert = UIAlertController(title: "Sign Up Failed", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true, completion: nil)
    }
    
}
