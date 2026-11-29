import UIKit

class signupViewController: UIViewController {

    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!

    @IBAction func signupTapped(_ sender: UIButton) {

        let name = nameTextField.text ?? ""
        let email = emailTextField.text ?? ""
        let password = passwordTextField.text ?? ""

        if name.isEmpty || email.isEmpty || password.isEmpty {

            showAlert(message: "Please fill all fields")
            return
        }

        let success = DatabaseManager.shared.signup(
            name: name,
            email: email,
            password: password
        )

        if success {

            showAlert(message: "Account created successfully")

        } else {

            showAlert(message: "Email already exists")
        }
    }

    func showAlert(message: String) {

        let alert = UIAlertController(
            title: "Message",
            message: message,
            preferredStyle: .alert
        )

        alert.addAction(
            UIAlertAction(
                title: "OK",
                style: .default
            ){
                _ in
                self.performSegue(withIdentifier: "login", sender: nil)
            }
        )

        present(alert, animated: true)
    }
}
