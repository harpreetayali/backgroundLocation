//
//  ViewController.swift
//  GPSBackground
//
//  Created by Harpreet Singh on 04/04/24.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var locationLabel: UILabel!
    
    @IBOutlet weak var timerLabel: UILabel!
    var currentTime = 0
    override func viewDidLoad() {
        super.viewDidLoad()
        NotificationCenter.default.addObserver(self, selector: #selector(updatedLocation(notification:)), name: NSNotification.Name(rawValue: "LocationCoords"), object: nil)
        MyLocationManager.shared.locationManager.requestAlwaysAuthorization()
        MyLocationManager.shared.getLocation()
        Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] timer in
            guard let self else { return }
            self.currentTime += 1
            DispatchQueue.main.async {
                self.timerLabel.text = String(self.currentTime)
            }
        }
    }
    
    @objc func updatedLocation(notification: Notification){
        if let userInfo = notification.userInfo{
            let lat = String(userInfo["lat"] as? Double ?? 0)
            let long = String(userInfo["long"] as? Double ?? 0)
            locationLabel.text = "Location: \(lat) : \(long)"
        }
    }


}

