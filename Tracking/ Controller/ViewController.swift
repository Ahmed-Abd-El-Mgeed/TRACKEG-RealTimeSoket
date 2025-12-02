//
//  ViewController.swift
//  Tracking
//
//  Created by Ahmed Abd El mged on 22/02/2022.
//

import UIKit
import Alamofire
import GoogleMaps
import GooglePlaces
import MapKit


class ViewController: UIViewController {
    
    @IBOutlet weak var Viw: UIView!
    
//    var locationManager: CLLocationManager!
//    var currentLocation: CLLocation?
//    var mapView: GMSMapView!
//    var placesClient: GMSPlacesClient!
//    var preciseLocationZoomLevel: Float = 15.0
//    var approximateLocationZoomLevel: Float = 10.0
//
    // An array to hold the list of likely places.
    var likelyPlaces: [GMSPlace] = []

    // The currently selected place.
    var selectedPlace: GMSPlace?
          
    
    @IBOutlet weak var timeRefrsh: UILabel!
    
    var label = UILabel()
    var locatiion = UILabel()
    
    var menuList: [TestModel] = []
    
    var timer = Timer()
    var secondsRemaining = 10

    @IBOutlet weak var testMaps: MKMapView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
       
        
          getTest()
//        Initialize the location manager.
//        locationManager = CLLocationManager()
//        locationManager.desiredAccuracy = kCLLocationAccuracyBest
//        locationManager.requestWhenInUseAuthorization()
//        locationManager.distanceFilter = 50
//        locationManager.startUpdatingLocation()
//        locationManager.delegate = self
//        placesClient = GMSPlacesClient.shared()
        
        
        // Viewww Mappp
        GMSServices.provideAPIKey("AIzaSyAlWYFKlgJItB60y_kJkAVpMXvNytH6yLo")
        
        // the open view on Map
        let camera = GMSCameraPosition.camera(withLatitude: 30.1050177777778, longitude: 31.7039511111111, zoom: 11.0)
        let mapView = GMSMapView.map(withFrame: CGRect.zero, camera: camera)
        self.view = mapView
        
        self.view.addSubview(mapView)
        
    //   self.view.sendSubviewToBack(mapView)
      // self.Viw.bringSubviewToFront(timeRefrsh)

        
       // mapView.mapType = .satellite
       // mapView.mapType = .hybrid
       //mapView.mapType = .terrain

        
        // Creates a marker in the center of the map.
        let marker = GMSMarker()

        marker.position = CLLocationCoordinate2D(latitude: 30.1050177777778, longitude: 31.7039511111111)
        marker.title = "Car"
        marker.snippet = "Kia"
        marker.icon = UIImage(named: "67528_camaro_car_sports car_icon")
        marker.map = mapView
        
        //comment this line if you don't wish to put a callout bubble
         mapView.selectedMarker = marker
        
        
       // let label = UILabel(frame: CGRect(x: 0, y: 0, width: 200, height: 21))
        label.frame = CGRect(x: 0, y: 0, width: 200, height: 21)
        label.center = CGPoint(x: 70, y: 50)
        label.textAlignment = .center
        label.text = "\(self.secondsRemaining) Refresh After"

        self.view.addSubview(label)
        
        locatiion.frame = CGRect(x: 0, y: 0, width: 300, height: 21)
        locatiion.center = CGPoint(x: 70, y: 700)
        locatiion.textAlignment = .center
        locatiion.text = "152 North East"

        self.view.addSubview(locatiion)
        
//        NSLayoutConstraint.activate([
//            locatiion.heightAnchor.constraint(equalToConstant: 50),
//            view.bottomAnchor.constraint(equalTo: locatiion.bottomAnchor),
//            view.leadingAnchor.constraint(equalTo: locatiion.leadingAnchor),
//            view.trailingAnchor.constraint(equalTo: locatiion.trailingAnchor)
//            ])
        


        
        Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { (Timer) in
             if self.secondsRemaining > 0 {
                 
                 print ("\(self.secondsRemaining) seconds")
                 self.updateCounting()
                 self.secondsRemaining -= 1
                 self.label.text = "\(self.secondsRemaining) Refresh After"
                 
                 
             } else {
                 
                // Timer.invalidate()
                 self.updateCounting()
                 self.secondsRemaining = 10
                 self.secondsRemaining -= 1
                 self.label.text = "\(self.secondsRemaining) Refresh After"
                 
             }
         }
     
    }

    func getTest(){
        
    
        TesTAPI.TeST(view: self.view) { (error, success, list) in
            if error != nil || !success {
                return
            }
            guard let mList = list else {
                return
            }
            
            print("XXXXXXXXx")
            print(mList.latitude)

           
        }
    }
    
    func startTimer() {
        
    Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { (Timer) in
        if self.secondsRemaining > 0 {
            
            print ("\(self.secondsRemaining) seconds")
            self.updateCounting()
            self.secondsRemaining -= 1
            self.label.text = "\(self.secondsRemaining) Refresh After"
            
            
        } else {
           // Timer.invalidate()
            self.startTimer()
            
        }
     }
    }
    
    func updateCounting(){
        print("counting..")
    }
    
    
    
}



//        self.timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true, block: { _ in
//            self.updateCounting()
//
//          })


// I have taken a pin image which is a custom image
//let markerImage = UIImage(named: "4047318-20")!.withRenderingMode(.alwaysTemplate)

//creating a marker view
//let markerView = UIImageView(image: markerImage)

//changing the tint color of the image
//marker.tintColor = UIColor.red
