//
//  ScannerViewModel.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 26.11.2025.
//

import Foundation
import Combine

/// ViewModel для управления сканированием Wi-Fi и Bluetooth устройств
final class ScannerViewModel: ObservableObject {
    @Published var alertMessage: MyCustomAlert? = nil
    @Published var wDevices: [LanDevice] = []
    @Published var bDevices: [BDevice] = []
    @Published var isScanning = false
    @Published var showDevices = false
    private var wlanScanner: ILanSearcher
    private var bluetoothScanner: IBluetoothSearcher
    private var storage: IDeviceStorage
    private var cancellable: Set<AnyCancellable> = []
    
    init(
        wlanScanner: ILanSearcher = LanSearcher(),
        bluetoothScanner:IBluetoothSearcher = BluetoothSearcher(),
        storage: IDeviceStorage = ServiceLocator.shared.storage
    ) {
        self.wlanScanner = wlanScanner
        self.bluetoothScanner = bluetoothScanner
        self.storage = storage
        subscribeWLANDivices()
        ssubscribeBDivices()
    }
}

//MARK: - Public functions

extension ScannerViewModel {
    func getWDevices() {
        isScanning = true
        wDevices = []
        showDevices = false
        wlanScanner.startScan()
    }
    
    func getBDevices() {
        isScanning = true
        bDevices = []
        showDevices = false
        bluetoothScanner.startBluetoothScan(timeout: 5)
        
    }
}

//MARK: - Private functions

extension ScannerViewModel {
    private func subscribeWLANDivices() {
        wlanScanner.scanFinished
            .receive(on: DispatchQueue.main)
            .sink { [weak self] devices in
                self?.wLanSearchSuccess(devices: devices)
            }
            .store(in: &cancellable)
        wlanScanner.scanFailed
            .receive(on: DispatchQueue.main)
            .sink { [weak self] error in
                self?.wLanSearchFailure(error: error)
            }
            .store(in: &cancellable)
    }

    private func ssubscribeBDivices() {
        bluetoothScanner.scanFinished
            .receive(on: DispatchQueue.main)
            .sink { [weak self] devices in
                self?.bluetoothSearchSuccess(devices: devices)
            }
            .store(in: &cancellable)
        bluetoothScanner.scanFailed
            .receive(on: DispatchQueue.main)
            .sink { [weak self] error in
                self?.bluetoothSearchFailure(error: error)
            }
            .store(in: &cancellable)
    }
}

//MARK: - Private helpers

extension ScannerViewModel {
    private func wLanSearchSuccess(devices: [LanDevice]) {
        isScanning = false
        alertMessage = .countInformation(count: devices.count, onOkPressed: {
            self.showDevices = true
        })
        wlanScanner.stopScan()
        wDevices = devices
        saveLanDevices(devices)
    }
    
    private func wLanSearchFailure(error: Error) {
        isScanning = false
        alertMessage =  error as? MyCustomAlert
        wlanScanner.stopScan()
    }
    
    private func bluetoothSearchSuccess(devices: [BDevice]) {
        isScanning = false
        alertMessage = .countInformation(count: devices.count, onOkPressed: { [self] in
            self.showDevices = true
        })
        bDevices = devices
        saveLBDevices(devices)
    }
    
    private func bluetoothSearchFailure(error: Error) {
        isScanning = false
        alertMessage =  error as? MyCustomAlert
    }
}

// MARK: - Persistence / Save Devices

extension ScannerViewModel {
    
    private func saveLanDevices(_ devices: [LanDevice]) {
        Task {
            do {
                try await storage.saveLDevices(lan: devices)
            } catch {
                self.alertMessage = .storageSaveError
            }
        }
    }
    
    private func saveLBDevices(_ devices: [BDevice]) {
        Task {
            do {
                try await storage.saveBDevices(bluetooth: devices)
            } catch {
                self.alertMessage = .storageSaveError
            }
        }
    }
}
