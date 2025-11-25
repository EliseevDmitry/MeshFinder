//
//  Extension+LanDeviceEntity.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 25.11.2025.
//

import Foundation
import CoreData

extension LanDeviceEntity {
    func toLanDevice() -> LanDevice {
        LanDevice(
            ipAddress: self.ipAddress ?? "",
            mac: self.mac,
            name: self.name ?? "Unknown"
        )
    }
    
    func update(from device: LanDevice) {
        self.id = device.id
        self.name = device.name
        self.ipAddress = device.ipAddress
        self.mac = device.mac
    }
}
