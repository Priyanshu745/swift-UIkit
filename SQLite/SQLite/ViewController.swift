import UIKit
import SQLite3

class ViewController: UIViewController {

    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!

    @IBAction func loginTapped(_ sender: UIButton) {

        let email = emailTextField.text ?? ""
        let password = passwordTextField.text ?? ""

        if email.isEmpty || password.isEmpty {

            showAlert(message: "Please enter email and password")
            return
        }

        let success = DatabaseManager.shared.login(
            email: email,
            password: password
        )

        if success {

            showAlert(message: "Login successful")

        } else {

            showAlert(message: "Invalid email or password")
        }
    }

    func showAlert(message: String) {

        let alert = UIAlertController(
            title: "Login",
            message: message,
            preferredStyle: .alert
        )

        alert.addAction(
            UIAlertAction(
                title: "OK",
                style: .default
            )
        )

        present(alert, animated: true)
    }
    
    
    
    @IBAction func signupbutton(_ sender: UIButton) {
        
        performSegue(withIdentifier: "signup", sender: nil)
    }
}
