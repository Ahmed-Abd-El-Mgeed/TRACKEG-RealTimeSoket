//
//  SignIn.swift
//  Tracking
//
//  Created by Ahmed Abd El mged on 08/03/2022.
//

import UIKit
import AuthenticationServices


class SignIn: UIViewController, ASAuthorizationControllerDelegate {
    
    @IBOutlet weak var EmailField: UITextField!
    @IBOutlet weak var PasswordField: UITextField!
    @IBOutlet weak var RemmberMeUI: UISwitch!
    @IBOutlet weak var AppleView: UIView!
    @IBOutlet weak var ForgotPasswordUI: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUI()
        
    }
    
    
    func setUI(){
        
        hideKeyboardWhenTappedAround()
        Utilits.textFieldStyle(textField: EmailField, imageName: "")
        Utilits.textFieldStyle(textField: PasswordField, imageName: "")
        //  button.layer.cornerRadius = 5
        RemmberMeUI.transform = CGAffineTransform(scaleX: 0.75, y: 0.75)
        ForgotPasswordUI.titleLabel?.font = UIFont.boldSystemFont(ofSize: 12)
        ForgotPasswordUI.underline()
        
        if #available(iOS 13.0, *) {
            signInWithApple()
        }
    }
    
    
    @IBAction func ForgotAction(_ sender: Any) {
        
        NavigationManager.toTabBarHome(self)
        showLoadingView(on: self.view)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + .seconds(1), execute: {
            self.hideLoadingView()
            
        })
        
    }
    
    @available(iOS 13.0, *)
    func signInWithApple(){
        let appleBtn = ASAuthorizationAppleIDButton()
        appleBtn.translatesAutoresizingMaskIntoConstraints = false
        appleBtn.addTarget(self, action: #selector(didTapAppleBtn), for: .touchUpInside)
        self.AppleView.addSubview(appleBtn)
        appleBtn.cornerRadius = 6
        
        NSLayoutConstraint.activate([
            
            appleBtn.heightAnchor.constraint(equalToConstant: self.AppleView.frame.height),
            appleBtn.centerYAnchor.constraint(equalTo: self.AppleView.centerYAnchor),
            appleBtn.leadingAnchor.constraint(equalTo: self.AppleView.leadingAnchor, constant: 0),
            appleBtn.trailingAnchor.constraint(equalTo: self.AppleView.trailingAnchor, constant: 0)
        ])
    }
    
    @available(iOS 13.0, *)
    @objc
    func didTapAppleBtn(){
        
        let provider = ASAuthorizationAppleIDProvider()
        let request = provider.createRequest()
        request.requestedScopes = [.fullName ,.email]
        
        let controller = ASAuthorizationController(authorizationRequests: [request])
        controller.delegate = self // ASAuthorizationControllerDelegate
        controller.presentationContextProvider = self // ASAuthorizationControllerPresentationContextProviding
        controller.performRequests()
        
    }
}


extension SignIn: ASAuthorizationControllerPresentationContextProviding {
    @available(iOS 13.0, *)
    func presentationAnchor(for controller: ASAuthorizationController) -> ASPresentationAnchor {
        return self.view.window!
    }
}
























extension UIButton {
    func underline() {
        guard let text = self.currentTitle else { return }
        let attributedString = NSMutableAttributedString(string: text)
        attributedString.addAttribute(NSAttributedString.Key.underlineColor, value: self.titleColor(for: .normal)!, range: NSRange(location: 0, length: text.count))
        attributedString.addAttribute(NSAttributedString.Key.foregroundColor, value: self.titleColor(for: .normal)!, range: NSRange(location: 0, length: text.count))
        attributedString.addAttribute(NSAttributedString.Key.font, value: UIFont.systemFont(ofSize: 12), range: NSRange(location: 0, length: text.count))
        attributedString.addAttribute(NSAttributedString.Key.underlineStyle, value: NSUnderlineStyle.single.rawValue, range: NSRange(location: 0, length: text.count))
        self.setAttributedTitle(attributedString, for: .normal)
    }
}

