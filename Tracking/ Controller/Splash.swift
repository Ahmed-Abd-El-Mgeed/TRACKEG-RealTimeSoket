//
//  Splash.swift
//  Tracking
//
//  Created by Ahmed Abd El mged on 08/03/2022.
//

import UIKit

class Splash: UIViewController {
    
    
    @IBOutlet weak var SplashImage: UIImageView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        ToSignInVc()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        SplashImage.loadGif(name: "ford-mustang-ford")
    }
    func ToSignInVc(){
        DispatchQueue.main.asyncAfter(deadline: .now() + .seconds(3), execute: {
            NavigationManager.tosignIn(self)
        })
    }
                                      
}
