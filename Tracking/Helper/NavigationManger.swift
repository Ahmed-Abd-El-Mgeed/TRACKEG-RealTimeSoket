//
//  NavigationManger.swift
//  Tracking
//
//  Created by Ahmed Abd El mged on 07/03/2022.
//


import Foundation
import UIKit

public class NavigationManager {
    
    static func toSplash(_ vc: UIViewController){
        let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
        if let desVC = mainStoryboard.instantiateViewController(withIdentifier: "Splash") as? Splash {
            vc.present(desVC, animated: true)
        }
    }

    static func tosignIn(_ vc: UIViewController){
        let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
        if let desVC = mainStoryboard.instantiateViewController(withIdentifier: "SignIn") as? SignIn {
            vc.present(desVC, animated: true)
        }
    }
    
    
    static func toTabBarHome(_ vc: UIViewController){
        
        let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
        if let desVC = mainStoryboard.instantiateViewController(withIdentifier: "HomeTabBar") as? HomeTabBar {
            desVC.modalPresentationStyle = .fullScreen
            vc.present(desVC, animated: true)
        }

    }
    
  
}


