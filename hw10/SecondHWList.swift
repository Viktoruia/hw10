import UIKit

class SecondHWList: UIViewController {
    var user: UserProfil
    
    init(user: UserProfil) {
        self.user = user
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        secondList()
    }
    
    private func secondList() {
        view.backgroundColor = .white
        title = "Переданные данные"
        
        let labelStruct = UIStackView()
        labelStruct.axis = .vertical
        labelStruct.spacing = 20
        labelStruct.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(labelStruct)
        
        NSLayoutConstraint.activate([
            labelStruct.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            labelStruct.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
        
        let labelName = UILabel()
        labelName.text = user.name
        
        let labelAge = UILabel()
        labelAge.text = "\(user.age)"  
        
        let labelEmail = UILabel()
        labelEmail.text = user.email
        
        for element in [labelName, labelAge, labelEmail] {
            labelStruct.addArrangedSubview(element)
        }
    }
}
