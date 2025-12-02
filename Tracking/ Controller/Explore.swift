//
//  Explore.swift
//  Tracking
//
//  Created by Ahmed Abd El mged on 08/03/2022.
//

import UIKit
import Alamofire
import GoogleMaps
import GooglePlaces


class Explore: UIViewController,  CLLocationManagerDelegate , GMSMapViewDelegate {
    
    
    @IBOutlet var MapsView: GMSMapView!
    @IBOutlet weak var UserDataView: UIView!
    
    @IBOutlet weak var userImage: UIImageView!
    
    // Map Options
    // var MapsView = GMSMapView()
    var marker = GMSMarker()
    var path = GMSMutablePath()
    var zoom: Float = 15
    var curentzone: Float = 15
    var MapeType: GMSMapViewType = .normal
    var TrafficOption = false
    var locationManager = CLLocationManager()
    var LaT : Double = 0
    var LoN : Double = 0
    
    var timer = Timer()
    var secondsRemaining = 10
    var DataList: [TestModel] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        userImage.makeRounded()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        
        seTtUI()
        // the open view on Map
        let camera = GMSCameraPosition.camera(withLatitude: 30.0692043, longitude: 31.2135382, zoom: 16)
        
        MapsView = GMSMapView.map(withFrame: self.view.bounds, camera: camera)
        self.view.addSubview(MapsView)
        MapsView.settings.myLocationButton = true
        MapsView.padding = UIEdgeInsets(top: 0, left: 0, bottom: 80, right: 0)
        MapsView.isMyLocationEnabled = true
        MapsView.mapType = .normal
        //MapsView.isTrafficEnabled = Trafiic
        curentzone = MapsView.camera.zoom
        print("....\(curentzone)")
        MapsView.delegate = self
        
        marker.position = CLLocationCoordinate2D(latitude: 30.0692043, longitude: 31.2135382)
        marker.title = "Car"
        marker.snippet = "Kia"
        //  marker.icon = UIImage(named: "67528_camaro_car_sports car_icon")
        marker.map = MapsView
        
        UserDataView.superview?.bringSubviewToFront(UserDataView)
        
        
        
        let button = UIButton(frame: CGRect(x: 100, y: 100, width: 100, height: 50))
        button.backgroundColor = .green
        button.setTitle("Test Button", for: .normal)
        button.addTarget(self, action: #selector(buttonAction), for: .touchUpInside)
        
      //  self.view.addSubview(button)
        
        
    }
    @objc func buttonAction(sender: UIButton!) {
        print("Button tapped")
        guard let lat = self.MapsView.myLocation?.coordinate.latitude, let lng = self.MapsView.myLocation?.coordinate.longitude else {
            return
        }
        
        let camera = GMSCameraPosition.camera(withLatitude: lat, longitude: lng, zoom: 16)
        self.MapsView.animate(to: camera)
    }
    
    func seTtUI(){
        
        UserDataView.layer.cornerRadius = 6
        UserDataView.clipsToBounds = true
        
    }
    
    func callGooogleMaps(){
        
    }
    
    
    @IBAction func Test(_ sender: UIButton) {
        
        print("DDDD")
        
        guard let lat = self.MapsView.myLocation?.coordinate.latitude, let lng = self.MapsView.myLocation?.coordinate.longitude else {
            return
        }
        
        let camera = GMSCameraPosition.camera(withLatitude: lat, longitude: lng, zoom: 16)
        self.MapsView.animate(to: camera)
    }
    
    
    
    
}





extension UIImageView {

    func makeRounded() {

        self.layer.borderWidth = 1.5
        self.layer.masksToBounds = false
        self.layer.borderColor = UIColor.black.cgColor
        self.layer.cornerRadius = self.frame.height / 2
        self.clipsToBounds = true
    }
}



//func annotationsOnMap() {
//    
//   
//    
//    for location in locations {
//        
//        let camera = GMSCameraPosition.camera(withLatitude: (location.latitude), longitude: (location.longitude), zoom: 14.0)
//        MapsView = GMSMapView.map(withFrame: self.view.bounds, camera: camera)
//        
//        
//        for location in locations {
//            let state_marker = GMSMarker()
//            state_marker.position = CLLocationCoordinate2D(latitude: location.latitude, longitude: location.longitude)
//            state_marker.title = location.title
//            state_marker.snippet = "Hey, this is \(location.title)"
//            state_marker.icon = UIImage(named: "Carr")
//
//            state_marker.map = MapsView
//        }
//    }
//    
//    
//    self.view.addSubview(MapsView)
//    UserDataView.superview?.bringSubviewToFront(UserDataView)
//    stackCounter.superview?.bringSubviewToFront(stackCounter)
//    stackMapOptions.superview?.bringSubviewToFront(stackMapOptions)
//}
