import UIKit

class ViewController: UIViewController {


    @IBOutlet weak var statusLabel: UILabel!
    
    var studentName = ""

    override func viewDidLoad() {
        super.viewDidLoad()

        statusLabel.text = "No student added"
    }

    

    @IBAction func addTapped(_ sender: UIBarButtonItem) {

        let alert = UIAlertController(
            title: "Add Student",
            message: "Enter student name",
            preferredStyle: .alert
        )

        alert.addTextField { textField in
            textField.placeholder = "Student Name"
        }

        alert.addAction(
            UIAlertAction(title: "Cancel", style: .cancel)
        )

        alert.addAction(
            UIAlertAction(title: "Add", style: .default) { _ in

                if let name = alert.textFields?.first?.text,
                   !name.isEmpty {

                    self.studentName = name

                    self.statusLabel.text =
                        "Student Added\nName: \(name)"
                }
            }
        )

        present(alert, animated: true)
    }

    

    @IBAction func editTapped(_ sender: UIBarButtonItem) {

        if studentName.isEmpty {
            statusLabel.text = "No student to edit"
            return
        }

        let alert = UIAlertController(
            title: "Edit Student",
            message: "Enter new student name",
            preferredStyle: .alert
        )

        alert.addTextField { textField in
            textField.text = self.studentName
        }

        alert.addAction(
            UIAlertAction(title: "Cancel", style: .cancel)
        )

        alert.addAction(
            UIAlertAction(title: "Edit", style: .default) { _ in

                if let newName = alert.textFields?.first?.text,
                   !newName.isEmpty {

                    self.studentName = newName

                    self.statusLabel.text =
                        "Student Edited\nName: \(newName)"
                }
            }
        )

        present(alert, animated: true)
    }

    
    @IBAction func deleteTapped(_ sender: UIBarButtonItem) {

        if studentName.isEmpty {
            statusLabel.text = "No student to delete"
            return
        }

        let alert = UIAlertController(
            title: "Delete Student",
            message: "Do you want to delete \(studentName)?",
            preferredStyle: .alert
        )

        alert.addAction(
            UIAlertAction(title: "Cancel", style: .cancel)
        )

        alert.addAction(
            UIAlertAction(title: "Delete", style: .destructive) { _ in

                self.studentName = ""

                self.statusLabel.text =
                    "Student Deleted"
            }
        )

        present(alert, animated: true)
    }
}
