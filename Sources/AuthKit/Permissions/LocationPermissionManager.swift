//
//  File.swift
//  AuthKit
//
//  Created by  routpradyumna91@gmail.com on 07/12/26.
//

import Foundation
import CoreLocation

/// `Location Authorization Type`
///
public enum LocationAuthorizationType {
    case whenInUse
    case always
}


/// `Location Permission Manager`
///
public final class LocationPermissionManager: NSObject, CLLocationManagerDelegate {
    
    private let locationManager = CLLocationManager()
    public var onAuthorizedStatus: ((CLAuthorizationStatus) -> Void)?
    
    public override init() {
        super.init()
        locationManager.delegate = self
    }
    
    // Request Location Permission
    public func requestPermission(type: LocationAuthorizationType) {
        switch type {
        case .whenInUse:
            locationManager.requestWhenInUseAuthorization()
        case .always:
            locationManager.requestAlwaysAuthorization()
        }
    }
    
    
    // Called when authorization status changes
    public func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        
        // Manage Authorization Here
        checkAuthorizationStatus(manager.authorizationStatus)
        
        // Give the user the power to handle the authorization change status.
        // onAuthorizedStatus?(manager.authorizationStatus)
    }
    
    private func checkAuthorizationStatus(_ status: CLAuthorizationStatus) {
        switch status {
        case .notDetermined:
            print("Not Determined")
        case .restricted:
            print("Restricted")
        case .denied:
            print("Denied")
        case .authorizedAlways:
            print("Always Authorized")
        case .authorizedWhenInUse:
            print("When In Use Authorized")
        case .authorized:
            print("Authorized")
        @unknown default:
            print("Unknown Status")
        }
    }
}
