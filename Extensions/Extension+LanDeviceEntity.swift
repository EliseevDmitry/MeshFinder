//
//  Extension+LanDeviceEntity.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 25.11.2025.
//

import Foundation
import CoreData

extension LanDeviceEntity {
    enum Const {
        static let unknown = "Unknown"
    }
    
    func toLanDevice() -> LanDevice {
        LanDevice(
            id: self.id ?? UUID(),
            ipAddress: self.ipAddress ?? Const.unknown,
            mac: self.mac ?? Const.unknown,
            name: self.name ?? Const.unknown,
            date: self.date
        )
    }
    
    func update(from device: LanDevice, date: Date) {
        self.id = device.id
        self.name = device.name
        self.ipAddress = device.ipAddress
        self.mac = device.mac
        self.date = date
    }
}
