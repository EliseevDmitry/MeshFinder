//
//  Model.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 25.11.2025.
//

import Foundation
import CoreBluetooth

protocol IDeviceProtocol: Identifiable {
    var id: UUID { get set }
    var type: DeviceType { get }
    var name: String { get }
    var date: Date? { get set }
}

enum DeviceType {
    case bluetooth
    case wifi
}

//MARK: - Bluetooth Device Model

struct BDevice: IDeviceProtocol {
    var id = UUID()
    let type = DeviceType.bluetooth
    let name: String
    let uuid: UUID
    let rssi: Int
    let state: CBPeripheralState
    var date: Date?
    
    var deviceState: String {
        switch state {
        case .disconnected:
            return "Отключено"
        case .connecting:
            return "Подключение..."
        case .connected:
            return "Подключено"
        case .disconnecting:
            return "Отключение..."
        @unknown default:
            return "Неизвестное состояние"
        }
    }
}

//MARK: - Wi-Fi Device Model

struct LanDevice: IDeviceProtocol {
    var id = UUID()
    let type = DeviceType.wifi
    let ipAddress: String
    let mac: String
    let name: String
    var date: Date?
}

//MARK: - ScanHistory Model

struct SectionItem: Identifiable {
    let id = UUID()
    let date: Date
    let devices: [any IDeviceProtocol]
}
