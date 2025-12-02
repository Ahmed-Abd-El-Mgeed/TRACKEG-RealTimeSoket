//
//  Extensions+Controller.swift
//  Tracking
//
//  Created by Ahmed Abd El mged on 08/03/2022.
//


import UIKit
import JGProgressHUD

let hud = JGProgressHUD(style: .dark)

extension UIViewController {
    func showLoadingView(on view: UIView){
     // hud.textLabel.text = NSLocalizedString("", comment: "")
        hud.show(in: view)
    }
    
    func hideLoadingView(){
        hud.dismiss(animated: true)
    }
    

    
  
}
