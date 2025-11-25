//
//  BluetoothSearcher.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 25.11.2025.
//

import Foundation
import CoreBluetooth

/*
 NSBluetoothAlwaysUsageDescription - The app requires permission to use Bluetooth to scan for nearby devices.
 NSBluetoothPeripheralUsageDescription - To detect Bluetooth devices, permission is required.
 */

protocol IBluetoothSearcher: AnyObject {
    func bluetoothDevicesUpdated(_ devices: [BDevices])
}


final class BluetoothSearcher: NSObject  {
    
    private var centralManager: CBCentralManager!
    private(set) var bluetoothDevices: [BDevices] = []
    
    weak var delegate: IBluetoothSearcher?
        
        // Фоновая очередь для сканирования
        private let bluetoothQueue = DispatchQueue(label: "meshfinder.bluetooth")
    
    //подумать над очередью и делегатом
    override init() {
            super.init()
            self.centralManager = CBCentralManager(delegate: self, queue: bluetoothQueue)
        }
    
}

// MARK: - IBluetoothSearcher conformance

extension BluetoothSearcher {

    

    func centralManagerDidUpdateState(_ central: CBCentralManager) {
        switch central.state {
        case .unknown:
            print("Bluetooth ON")
        case .resetting:
            print("Bluetooth ON")
        case .unsupported:
            print("Bluetooth ON")
        case .unauthorized:
            print("Bluetooth ON")
        case .poweredOff:
            print("Bluetooth not available: \(central.state)")
        case .poweredOn:
            print("Bluetooth ON")
            startBluetoothScan()
        @unknown default:
            fatalError()
        }
        
    }
    
//    ■ Если Bluetooth отключен или недоступен.
//    ■ Если сканирование завершено:
//    ■ Уведомление об успешном завершении с количеством
//    найденных устройств.
//    ■ Если возникли ошибки при попытке сканирования.
//    ■ Если нет доступа к локальной сети.

}

//MARK: - CBCentralManagerDelegate conformance

extension BluetoothSearcher: CBCentralManagerDelegate {
 
    func centralManager(
        _ central: CBCentralManager,
        didDiscover peripheral: CBPeripheral,
        advertisementData: [String : Any],
        rssi RSSI: NSNumber
    ) {
        let device = BDevices(
            name: peripheral.name ?? "Unknown",
            uuid: peripheral.identifier,
            rssi: RSSI.intValue,
            state: peripheral.state
        )
        
        // избегаем дубликатов
        if !bluetoothDevices.contains(where: { $0.uuid == device.uuid }) {
            bluetoothDevices.append(device)
        }
        
        DispatchQueue.main.async { [weak self] in
                    self?.delegate?.bluetoothDevicesUpdated(self?.bluetoothDevices ?? [])
                }
    }
    
}

//MARK: - Private functions

extension BluetoothSearcher {
    
    //подумать над сканированием в фоне
    func startBluetoothScan() {
        bluetoothDevices.removeAll()
        centralManager.scanForPeripherals(
            withServices: nil,
            options: [
                CBCentralManagerScanOptionAllowDuplicatesKey: false
            ]
        )
    }
    
    func stopBluetoothScan() {
        centralManager.stopScan()
    }
}
