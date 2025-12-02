//
//  HomeTabBar.swift
//  Tracking
//
//  Created by Ahmed Abd El mged on 08/03/2022.
//

import UIKit

class HomeTabBar: UIViewController  {
    
    
    @IBOutlet weak var contentView: UIView!
    @IBOutlet weak var tabBarView: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        seTabBartUI()
        DispatchQueue.main.asyncAfter(deadline: .now(), execute: {
            self.toExplore ()
        })
       

    }
    
    func seTabBartUI(){
        
        tabBarView.layer.cornerRadius = 6
        tabBarView.clipsToBounds = true
        
    }
    
    func toExplore () {
        guard let Explore = self.storyboard?.instantiateViewController(withIdentifier: "Explore") as? Explore else {return}
        contentView.addSubview(Explore.view)
        self.addChild(Explore)
        Explore.didMove(toParent: self)
    }
    
    func toMyVechiles () {
        guard let MyVechiles = self.storyboard?.instantiateViewController(withIdentifier: "MyVechiles") as? MyVechiles else {return}
        contentView.addSubview(MyVechiles.view)
        self.addChild(MyVechiles)
        MyVechiles.didMove(toParent: self)
    }
    
    func toNotifications () {
        guard let Notifications = self.storyboard?.instantiateViewController(withIdentifier: "Notifications") as? Notifications else {return}
        contentView.addSubview(Notifications.view)
        self.addChild(Notifications)
        Notifications.didMove(toParent: self)
    }
    
    func toMyProfile () {
        guard let MyProfile = self.storyboard?.instantiateViewController(withIdentifier: "MyProfile") as? MyProfile else {return}
        contentView.addSubview(MyProfile.view)
        self.addChild(MyProfile)
        MyProfile.didMove(toParent: self)
        
      
        
    }
    
    @IBAction func onClickTabBar(_ sender: UIButton) {
        
        let tag = sender.tag
        print(tag)
        
        if tag == 1 {
            toExplore ()
        } else if tag == 2 {
            toMyVechiles ()
        } else if tag == 3 {
            toNotifications ()
        } else {
            toMyProfile ()
        }
        
    }
    
    
}
