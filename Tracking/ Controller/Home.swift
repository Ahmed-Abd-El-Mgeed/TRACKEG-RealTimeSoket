//
//  Home.swift
//  Tracking
//
//  Created by Ahmed Abd El mged on 27/02/2022.
//

import UIKit
import Alamofire
import GoogleMaps
import GooglePlaces


class Home: UIViewController, CLLocationManagerDelegate , GMSMapViewDelegate {
    
    @IBOutlet weak var NavigationView: UIView!
    
    
    @IBOutlet weak var RefreshText: UILabel!
    @IBOutlet weak var Traffic: UIButton!
    @IBOutlet weak var Maptype: UIButton!
    @IBOutlet weak var zoomOut: UIButton!
    @IBOutlet weak var zoomIn: UIButton!
    @IBOutlet weak var AdreesName: UILabel!
    @IBOutlet weak var Refresh: UIButton!
    
    // Map Options
    var MapsView = GMSMapView()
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

    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        
        getTest()
        UpdateData()
        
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
            print(mList.longitude)
            
            
            
            self.LaT = mList.latitude
            self.LoN = mList.longitude
            
            
            
            
            self.MapsView.removeFromSuperview()
            
            
            
            
            self.MapData(level: self.zoom, Type: self.MapeType, Trafiic: self.TrafficOption , lat: mList.latitude , lon: mList.longitude)
            
            let geoCoder = CLGeocoder()
            let location = CLLocation(latitude: self.LaT  , longitude: self.LoN) // City
            geoCoder.reverseGeocodeLocation(location, completionHandler: { [self] (placemarks, _) -> Void in
                placemarks?.forEach { (placemark) in
                    
                    
                    
                    var Countrry:String = ""
                    var Statee:String = ""
                    var townn:String = ""
                    var Streett:String = ""
                    var Road:String = ""
     
                    
                    if let Country = placemark.country
                    {
                        print("Country\(Country)")
                        Countrry = Country
                        
                    }
                    
                    if let State = placemark.administrativeArea
                    {
                        print("State\(State)")
                        Statee = State
                        
                    }
                    if let town = placemark.locality
                    {
                        print("townn\(town)")
                        townn = town                    }
                    
                    if let Street = placemark.subLocality
                    {
                        print("Streett\(Street)")
                        Streett = Street
                    }
                    
                    if let Roaad = placemark.name
                    {
                        print("XXXCCCDDD\(Roaad)")
                         Road = Roaad
                        
                    }
                    
                    
                    self.AdreesName.text = "  \(Countrry) \(Road)"
                    // print("XXXX\(self.AdreesName.text)")
                }
            })
            
        }
    }
    
    
    func callGooogleMaps(){
        
    }
    
    func MapData(level:Float,Type:GMSMapViewType,Trafiic: Bool , lat:Double , lon:Double) {
        
        // the open view on Map
        let camera = GMSCameraPosition.camera(withLatitude: lat, longitude: lon, zoom: level)
        
        MapsView = GMSMapView.map(withFrame: self.view.bounds, camera: camera)
        self.view.addSubview(MapsView)
        MapsView.settings.myLocationButton = true
        MapsView.padding = UIEdgeInsets(top: 0, left: 0, bottom: 60, right: 0)
        MapsView.isMyLocationEnabled = true
        MapsView.mapType = Type
        MapsView.isTrafficEnabled = Trafiic
        curentzone = MapsView.camera.zoom
        print("....\(curentzone)")
        MapsView.delegate = self

        
        //Location Manager code to fetch current location
        self.locationManager.delegate = self
        self.locationManager.startUpdatingLocation()
        
        
        
        // add Data Infront Of Map
        NavigationView.superview?.bringSubviewToFront(NavigationView)
        RefreshText.superview?.bringSubviewToFront(RefreshText)
        Traffic.superview?.bringSubviewToFront(Traffic)
        Maptype.superview?.bringSubviewToFront(Maptype)
        zoomIn.superview?.bringSubviewToFront(zoomIn)
        zoomOut.superview?.bringSubviewToFront(zoomOut)
        AdreesName.superview?.bringSubviewToFront(AdreesName)
        Refresh.superview?.bringSubviewToFront(Refresh)
        
        
        
        //Creates a marker in the center of the map.
      //  marker = GMSMarker()
        marker.position = CLLocationCoordinate2D(latitude: lat, longitude: lon)
        marker.title = "Car"
        marker.snippet = "Kia"
        marker.icon = UIImage(named: "67528_camaro_car_sports car_icon")
        marker.map = MapsView
        
     
        
//        // Test Move Car
//        let inialLat:Double = self.LaT
//        let inialLong:Double = self.LoN
//        self.path.add(CLLocationCoordinate2DMake(self.LaT, self.LoN))
//
//        //set poly line on mapview
//        let rectangle = GMSPolyline(path: self.path)
//        rectangle.strokeWidth = 5.0
//        marker.map = MapsView
//        rectangle.map = MapsView
//        //Zoom map with path area
//        let loc : CLLocation = CLLocation(latitude: inialLat, longitude: inialLong)
//        updateMapFrame(newLocation: loc, zoom: 17)
//
//        // play
//        marker.position = CLLocationCoordinate2DMake( self.LaT, self.LoN)
//        marker.rotation = 35
//        marker.icon = UIImage(named: "map_car_running.png")
//        marker.map = MapsView
        
        
        

        
    }
    
    //Zoom map with cordinate
    func updateMapFrame(newLocation: CLLocation, zoom: Float) {
        let camera = GMSCameraPosition.camera(withTarget: newLocation.coordinate, zoom: zoom)
        self.MapsView.animate(to: camera)
    }
    
   
//    func mapView(_ mapView: GMSMapView, didTap marker: GMSMarker) -> Bool {
//        print("InfoView tapped")
//
////        let viewDemo = UIView()
////        viewDemo.frame = CGRect(x: 50, y: 50, width: 50, height: 50)
////        self.view.addSubview(viewDemo)
//        return true
//    }
//
    
    //Location Manager delegates
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        
        let location = locations.last
        let camera = GMSCameraPosition.camera(withLatitude: (location?.coordinate.latitude)!, longitude: (location?.coordinate.longitude)!, zoom: 17.0)
        self.MapsView.animate(to: camera)
        //Finally stop updating location otherwise it will come again and again in this delegate
        self.locationManager.stopUpdatingLocation()
        
    }
    
    private func locationManager(manager: CLLocationManager,
                         didFailWithError error: NSError){
        
        print("An error occurred while tracking location changes : \(error.description)")
    }
    
    
    func UpdateData(){
        
        Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { (Timer) in
            if self.secondsRemaining > 0 {
                
                print ("\(self.secondsRemaining) seconds")
                self.updateCounting()
                self.secondsRemaining -= 1
                self.RefreshText.text = "\(self.secondsRemaining) Refresh After"
                
            } else {
                
                // Timer.invalidate()
                self.updateCounting()
                self.secondsRemaining = 10
                self.secondsRemaining -= 1
                self.RefreshText.text = "\(self.secondsRemaining) Refresh After"
                self.getTest()
            }
        }
        
    }
    
    
    
    func updateCounting(){
        print("counting..")
    }
    
    func mapView(_ mapView: GMSMapView, didChange position: GMSCameraPosition) {
        zoom = mapView.camera.zoom
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    @IBAction func Refresh(_ sender: Any) {
        
        
        
        print("refreshing..")
      //  self.getTest()
        self.secondsRemaining = 10
        self.RefreshText.text = "\(self.secondsRemaining) Refresh After"
        
        
        
        self.MapsView.animate(toZoom: 15)
        
        

        //Creates a marker in the center of the map.
        marker.position = CLLocationCoordinate2D(latitude: 30.033333, longitude: 31.233334)
        marker.title = "Car"
        marker.snippet = "Kia"
        
        marker.icon = UIImage(named: "map_car_running")
        marker.icon = GMSMarker.markerImage(with: UIColor.red)

        
       // marker.image = marker.icon?.image.withRenderingMode(.alwaysTemplate)
       // iconView.tintColor = theCohsienColor
        
        marker.map = MapsView
        
        print("XXXXXXXX..")
        
 
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
 
    @IBAction func Plus(_ sender: Any) {
        
        self.curentzone = curentzone + 1
        self.MapsView.animate(toZoom: curentzone)
        
//        if self.curentzone < 16 {
//            MapsView.removeFromSuperview()
//            self.curentzone = curentzone + 1
//            print("plus \(curentzone)")
//            MapData(level: curentzone, Type: MapeType, Trafiic: TrafficOption , lat: LaT , lon: LoN)
//        }else {print("Stopp")}
        
        
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    @IBAction func Minus(_ sender: Any) {
        
        self.curentzone = curentzone - 1
        self.MapsView.animate(toZoom: curentzone)
        
//        if self.curentzone > 5 {
//            MapsView.removeFromSuperview()
//            self.curentzone = curentzone - 1
//            print("Minus \(curentzone)")
//            MapData(level: curentzone, Type: MapeType, Trafiic: TrafficOption , lat: LaT , lon: LoN)
//        }else {print("Stopp")}
        
        
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    @IBAction func Maptype(_ sender: Any) {
        
        
        self.MapsView.mapType =  .hybrid
        
    //    if self.MapeType == .normal {
        
//        if self.MapeType == .normal {
//            MapsView.removeFromSuperview()
//            self.MapeType = .satellite
//            MapData(level: curentzone, Type: MapeType, Trafiic: TrafficOption , lat: LaT , lon: LoN)
//
//
//        }
//        else if self.MapeType == .satellite {
//            MapsView.removeFromSuperview()
//            self.MapeType = .hybrid
//            MapData(level: curentzone, Type: MapeType, Trafiic: TrafficOption , lat: LaT , lon: LoN)
//
//        }
//        else if self.MapeType == .hybrid {
//
//            MapsView.removeFromSuperview()
//            self.MapeType = .terrain
//            MapData(level: curentzone, Type: MapeType, Trafiic: TrafficOption , lat: LaT , lon: LoN)
//
//        }
//        else if self.MapeType == .terrain {
//            MapsView.removeFromSuperview()
//            self.MapeType = .normal
//            MapData(level: curentzone, Type: MapeType, Trafiic: TrafficOption , lat: LaT , lon: LoN)
//
//        }
        
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    @IBAction func TraFicChoose(_ sender: Any) {
        
        if TrafficOption == false {
            TrafficOption = true
            MapsView.removeFromSuperview()
            MapData(level: curentzone, Type: MapeType, Trafiic: TrafficOption , lat: LaT , lon: LoN)
        } else if   TrafficOption == true {
            TrafficOption = false
            MapsView.removeFromSuperview()
            MapData(level: curentzone, Type: MapeType, Trafiic: TrafficOption , lat: LaT , lon: LoN)
        }
        
    }
}


//extension Home: GMSMapViewDelegate {
//
//    func mapView(_ mapView: GMSMapView ,  didTapInfoWindowOf marker: GMSMarker){
//
//        print("ClicK")
//    }
//
//    func mapView(_ mapView: GMSMapView, didTapInfoWindowOf marker: GMSMarker) {
//
//        print("ClicK")
//
//    }
//
//}
