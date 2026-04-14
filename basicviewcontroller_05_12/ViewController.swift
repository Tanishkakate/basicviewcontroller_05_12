////
//  ViewController.swift
//  15_10_25_FirstApplication
//
////
//  ViewController.swift
//  15_10_25_FirstApplication
//
// .
//

import UIKit

class ViewController: UIViewController {

    var welcomeLabel : UILabel?
    var usernameTextField : UITextField?
    var btnSubmit : UIButton?
    
    override func viewDidLoad() {
        super.viewDidLoad()   /// calls  or initiatilize parent method
        welcomeScreen()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
    }
    func welcomeScreen(){
        let rectForLabel = CGRect(x: 50, y:100, width: self.view.frame.width - 100, height: 50)
        welcomeLabel = UILabel(frame: rectForLabel)
        welcomeLabel!.text = "Welcome "
        welcomeLabel!.font = UIFont(name: "Georgia", size: 20.0)
        welcomeLabel!.textColor = .brown
        welcomeLabel!.backgroundColor = .lightGray
        welcomeLabel!.layer.borderColor = .init(red: 50, green: 50, blue: 50, alpha: 1.0)
        welcomeLabel!.layer.borderWidth = 5.0
        
        self.view.addSubview(welcomeLabel!)
        
        let rectForTextField = CGRect(x: 50, y: 170, width: self.view.frame.width - 100, height: 50)
        usernameTextField = UITextField(frame: rectForTextField)
        usernameTextField!.placeholder = "Enter your name"
        usernameTextField!.textColor = .brown
        usernameTextField!.backgroundColor = .lightGray
        usernameTextField!.layer.borderColor = .init(red: 100, green: 100, blue: 100, alpha: 1.0)
        usernameTextField!.layer.borderWidth = 5.0
        
        self.view.addSubview(usernameTextField!)
        
        let rectForButton = CGRect(x: 50, y: 240, width: self.view.frame.width - 100, height: 50)
        btnSubmit = UIButton(frame: rectForButton)
        btnSubmit!.setTitle("Submit", for: .normal)
        btnSubmit!.backgroundColor = .cyan
        btnSubmit!.addTarget(self, action: #selector(btnSubmitClicked), for: .touchUpInside)
        self.view.addSubview(btnSubmit!)
    }
    
    @objc func btnSubmitClicked(){
        let extractedUsername = self.usernameTextField?.text
        welcomeLabel?.text = "Welcome  \(extractedUsername!)"
    }
}

