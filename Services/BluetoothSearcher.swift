//
//  BluetoothSearcher.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 25.11.2025.
//

import Foundation
import CoreBluetooth
import Combine

/*
 Установить разрешение в *.plist
 
 NSBluetoothAlwaysUsageDescription - The app requires permission to use Bluetooth to scan for nearby devices.
 NSBluetoothPeripheralUsageDescription - To detect Bluetooth devices, permission is required.
 */

//протокол внешнего доступа к методам сервиса (в т.ч. для тестирования)
protocol IBluetoothSearcher: AnyObject {
    var scanFinished: AnyPublisher<[BDevices], Never> { get }
    var scanFailed: AnyPublisher<Error, Never> { get }
    func startBluetoothScan(timeout: TimeInterval)
}

//сервис сканирования bluetooth через библиотеку CoreBluetooth
final class BluetoothSearcher: NSObject  {
    private let bluetoothQueue = DispatchQueue(label: "bluetooth.searcher")
    lazy var centralManager: CBCentralManager = {
        CBCentralManager(delegate: self, queue: bluetoothQueue)
    }()
    private(set) var bluetoothDevices: [BDevices] = []
    private let scanFinishedSubject = PassthroughSubject<[BDevices], Never>()
    var scanFinished: AnyPublisher<[BDevices], Never> {
        scanFinishedSubject.eraseToAnyPublisher()
    }
    private let scanFailedSubject = PassthroughSubject<Error, Never>()
    var scanFailed: AnyPublisher<Error, Never> {
        scanFailedSubject.eraseToAnyPublisher()
    }

    override init() {
        super.init()
    }
}

// MARK: - IBluetoothSearcher conformance

extension BluetoothSearcher: IBluetoothSearcher {
    func startBluetoothScan(timeout: TimeInterval = 5) {
        guard centralManager.state == .poweredOn else {
            getStateError(state: centralManager.state)
            return
        }
        bluetoothDevices.removeAll()
        bluetoothQueue.async { [weak self] in
            guard let self else { return }
            self.centralManager.scanForPeripherals(
                withServices: nil,
                options: [CBCentralManagerScanOptionAllowDuplicatesKey: false]
            )
            let workItem = DispatchWorkItem { [weak self] in
                guard let self else { return }
                self.centralManager.stopScan()
                self.scanFinishedSubject.send(self.bluetoothDevices)
            }
            self.bluetoothQueue.asyncAfter(deadline: .now() + timeout, execute: workItem)
        }
    }
}

//MARK: - CBCentralManagerDelegate conformance

extension BluetoothSearcher: CBCentralManagerDelegate {
    func centralManagerDidUpdateState(_ central: CBCentralManager) {
        getStateError(state: central.state)
    }
    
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
        if !bluetoothDevices.contains(where: { $0.uuid == device.uuid }) {
            bluetoothDevices.append(device)
        }
    }
}

extension BluetoothSearcher {
    private func getStateError(state: CBManagerState){
        switch state {
        case .poweredOn:
            break
        case .unknown:
            scanFailedSubject.send(MyCustomAlert.unknown)
        case .resetting:
            scanFailedSubject.send(MyCustomAlert.resetting)
        case .unsupported:
            scanFailedSubject.send(MyCustomAlert.unsupported)
        case .unauthorized:
            scanFailedSubject.send(MyCustomAlert.unauthorized)
        case .poweredOff:
            scanFailedSubject.send(MyCustomAlert.poweredOff)
        @unknown default:
            scanFailedSubject.send(MyCustomAlert.fatalError)
        }
    }
}
