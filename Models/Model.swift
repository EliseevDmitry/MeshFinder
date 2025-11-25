//
//  Model.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 25.11.2025.
//

import Foundation
import CoreBluetooth

protocol IDeviceProtocol: Identifiable {
    var id: UUID { get }
    var type: DeviceType { get }
}

enum DeviceType {
    case bluetooth
    case wifi
}

struct BDevices: IDeviceProtocol {
    let id = UUID()
    let type = DeviceType.bluetooth
    let name: String
    let uuid: UUID
    let rssi: Int //dBm
    let state: CBPeripheralState
}

struct LanDevice: IDeviceProtocol {
    let id = UUID()
    let type = DeviceType.wifi
    let ipAddress: String
    let mac: String?
    let name: String?
}


//-30    очень близко (~0-1 м)
//-50    близко (~1-3 м)
//-70    дальше (~3-10 м)
//-90    далеко (>10 м)
