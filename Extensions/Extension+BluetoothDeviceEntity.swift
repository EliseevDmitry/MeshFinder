//
//  Extension+BluetoothDeviceEntity.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 25.11.2025.
//

import Foundation

import CoreData
import CoreBluetooth

extension BluetoothDeviceEntity {
    func toBDevice() -> BDevices {
        BDevices(
            name: self.name ?? "Unknown",
            uuid: self.uuid ?? UUID(),
            rssi: Int(self.rssi),
            state: CBPeripheralState(rawValue: Int(self.state)) ?? .disconnected
        )
    }
    
    func update(from device: BDevices) {
        self.id = device.id
        self.name = device.name
        self.uuid = device.uuid
        self.rssi = Int16(device.rssi)
        self.state = Int16(device.state.rawValue)
    }
}
