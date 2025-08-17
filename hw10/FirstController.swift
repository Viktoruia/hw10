//
//  ViewController.swift
//  hw10
//
//  Created by Виктория  on 10.08.25.
//
//   ДЗ:
//    Передать строку через 5 контроллеров, отобразить в label в пятом.
//    Передать объект кастомного класса (минимум три свойства) в другой контроллер,
//    там отобразить в labels все свойства.

import UIKit

class FirstController: UIViewController {
    
    let nextButton = UIButton()
    var currentString: String
    
    init(currentString: String) {
        self.currentString = currentString
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUI()
    }
    
    
    private func setUI() {
        self.view.backgroundColor = .white
        
        title = "Первый контроллер"
        
        nextButton.setTitle("Следующий", for: .normal)
        nextButton.backgroundColor = .systemPink
        
        view.addSubview(nextButton)
        nextButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            nextButton.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 16),
            nextButton.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -16),
            nextButton.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -40),
            nextButton.heightAnchor.constraint(equalToConstant: 40),
        ])
        
        nextButton.addTarget(self, action: #selector(nextButtonOnTap), for: .touchUpInside)
        
    }
    
    
    @objc private func nextButtonOnTap() {
        let secondController = SecondController(buttonTitle: "Идем дальше", currentString: "Привет из первого контроллера")
        navigationController?.pushViewController(secondController, animated: true)
    }
    
}

