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
    enum Const {
        static let unknown = "Unknown"
    }
    
    func toBDevice() -> BDevice {
        BDevice(
            id: self.id ?? UUID(),
            name: self.name ?? Const.unknown,
            uuid: self.uuid ?? UUID(),
            rssi: Int(self.rssi),
            state: CBPeripheralState(rawValue: Int(self.state)) ?? .disconnected,
            date: self.date
        )
    }
    
    func update(from device: BDevice, date: Date) {
        self.id = device.id
        self.name = device.name
        self.uuid = device.uuid
        self.rssi = Int16(device.rssi)
        self.state = Int16(device.state.rawValue)
        self.date = date
    }
}
