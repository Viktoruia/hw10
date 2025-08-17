//
//  FifthController.swift
//  hw10
//
//  Created by Виктория  on 16.08.25.
//
import UIKit

class FifthController: UIViewController {
    
    let nextButton = UIButton()
    var currentString: String
    let textLabel = UILabel()
    
    
    init(currentString: String) {
        self.currentString = currentString
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        fifthList()
       
    }
    
    private func fifthList() {
        self.view.backgroundColor = .white
        title = "Пятый контроллер"
        
        textLabel.text = "\(currentString)"
        textLabel.textAlignment = .center
        textLabel.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(textLabel)
        
        NSLayoutConstraint.activate([
            textLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            textLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
        
        nextButton.setTitle("Отправить данные дальше", for: .normal)
        nextButton.backgroundColor = .systemPink
        
        view.addSubview(nextButton)
        nextButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            nextButton.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 16),
            nextButton.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -16),
            nextButton.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -40),
            nextButton.heightAnchor.constraint(equalToConstant: 40),
        ])
        
        nextButton.addTarget(self, action: #selector(secondHW), for: .touchUpInside)
    }
    @objc private func secondHW() {
        let userProfil = UserProfil(name: "Victoria", age: 23, email: "12345@gmail.com")
        let secondHWList = SecondHWList(user: userProfil)
        navigationController?.pushViewController(secondHWList, animated: true)
        
    }
    
    
}
