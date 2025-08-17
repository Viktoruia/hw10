import UIKit

class ThirdController: UIViewController {
    
    let nextButton = UIButton()
    var buttonTitle: String
    var currentString: String
    
    
    init(buttonTitle: String, currentString: String) {
        self.buttonTitle = buttonTitle
        self.currentString = currentString
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        thirdList()
    }
    
    private func thirdList() {
        self.view.backgroundColor = .white
        title = "Третий контроллер"
        
        nextButton.setTitle(buttonTitle, for: .normal)
        nextButton.backgroundColor = .systemCyan
        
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
        let fourthController = FourthController(buttonTitle: "Совсем чуть-чуть", currentString: "Привет из первого контроллера")
        navigationController?.pushViewController(fourthController, animated: true)
    }
    
}
