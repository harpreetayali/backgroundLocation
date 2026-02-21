//
//  MyLocationManager.swift
//  GPSBackground
//
//  Created by Harpreet Singh on 04/04/24.
//

import CoreLocation

class MyLocationManager:NSObject{
    static let shared = MyLocationManager()
    let locationManager = CLLocationManager()
    private override init(){
        super.init()
        locationManager.delegate = self
        locationManager.allowsBackgroundLocationUpdates = true
        locationManager.pausesLocationUpdatesAutomatically = false
        locationManager.distanceFilter = 0
        locationManager.desiredAccuracy = kCLLocationAccuracyBestForNavigation
    }
    
    func getLocation(){
        startLocationUpdates(manager: locationManager)
    }
    
    private func startLocationUpdates(manager:CLLocationManager){
        
        let status = manager.authorizationStatus

        // Handle each case of location permissions
        switch status {
        case .authorizedAlways:
            locationManager.requestLocation()
        case .authorizedWhenInUse:
            // Handle case
            locationManager.requestLocation()
        case .notDetermined:
            print("not handled notDetermined")
        case .restricted, .denied:
            print("not handled denied")
        @unknown default:
            print("not handled")
        }
    }
}

extension MyLocationManager:CLLocationManagerDelegate{
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        
        if let location = locations.first {
            print("Location: \(location.coordinate.latitude)  ::  \(location.coordinate.longitude)")
                let latitude = location.coordinate.latitude
                let longitude = location.coordinate.longitude
            NotificationCenter.default.post(name: NSNotification.Name("LocationCoords"), object: nil, userInfo: ["lat":latitude,"long":longitude])
            }
    }
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        startLocationUpdates(manager: manager)
    }
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("LocationError: \(error.localizedDescription)")
    }
}
