//
//  File.swift
//  AuthKit
//
//  Created by  routpradyumna91@gmail.com on 07/12/26.
//

import Foundation
import UserNotifications

/// `Notification Permission Manger`
///
public final class NotificationPermissionManager {
    
    private let notificationCenter = UNUserNotificationCenter.current()
    
    public init() {}
    
    // MARK: - Request Permission
    public func requestPermission() async throws -> Bool {
        
        // The method returns true if authorization is granted, otherwise false.
        try await notificationCenter.requestAuthorization(
            options: [.alert, .badge, .sound]
        )
        
    }
    
    
    // MARK: - Check Permission Status
    public func checkAuthorizationStatus() async -> UNAuthorizationStatus {
        // Unlike location permissions, notification authorization status is retrieved asynchronously.
        let setting = await notificationCenter.notificationSettings()
        
        return setting.authorizationStatus
    }
    
    
    // MARK: - Check Permission Result
    public func checkPermission() async -> Bool {
        let status = await checkAuthorizationStatus()
        
        return status == .authorized || status == .provisional
    }
    
}
