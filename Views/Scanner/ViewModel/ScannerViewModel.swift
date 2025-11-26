//
//  ScannerViewModel.swift
//  MeshFinder
//
//  Created by Dmitriy Eliseev on 26.11.2025.
//

import Foundation
import Combine

final class ScannerViewModel: ObservableObject {
    @Published var alertMessage: MyCustomAlert? = nil
    
    @Published var wDevices: [LanDevice] = []
    @Published var bDevices: [BDevices] = []
    @Published var isScanning = false
    @Published var showDevices = false
    @Published var showAnimation = false
    
    private var wlanScanner: IWLANSearcher
    private var bluetoothScanner: IBluetoothSearcher
    private var cancellable: Set<AnyCancellable> = []
    
    
    init(
        wlanScanner: IWLANSearcher = WLANSearcher(),
        bluetoothScanner:IBluetoothSearcher = BluetoothSearcher()
    ) {
        self.wlanScanner = wlanScanner
        self.bluetoothScanner = bluetoothScanner
        subscribeWLANDivices()
        ssubscribeBDivices()
    }
}

extension ScannerViewModel {
    
    func getWDevices() {
        showAnimation = true
        isScanning = true
        wDevices = []
        showDevices = false
        wlanScanner.startScan()
    }
    
    func getBDevices() {
        showAnimation = true
        isScanning = true
        bDevices = []
        showDevices = false
        bluetoothScanner.startBluetoothScan(timeout: 5)
       
    }
    
    func subscribeWLANDivices() {
        
        wlanScanner.scanFinished
            .receive(on: DispatchQueue.main)
            .sink { [weak self] devices in
                self?.isScanning = false
                self?.showAnimation = false
                self?.alertMessage = .countInformation(count: devices.count, onOkPressed: {
                    self?.showDevices = true
                })
                self?.wDevices = devices
                self?.wlanScanner.stopScan()
            }
            .store(in: &cancellable)
        
        wlanScanner.scanFailed
            .receive(on: DispatchQueue.main)
            .sink { [weak self] error in
                self?.isScanning = false
                self?.showAnimation = false
                self?.alertMessage =  error as? MyCustomAlert
                self?.wlanScanner.stopScan()
            }
            .store(in: &cancellable)
    }
    
    func ssubscribeBDivices() {
        
        bluetoothScanner.scanFinished
            .receive(on: DispatchQueue.main)
            .sink { [weak self] devices in
                self?.isScanning = false
                self?.showAnimation = false
                self?.alertMessage = .countInformation(count: devices.count, onOkPressed: {
                    self?.showDevices = true
                })
                self?.bDevices = devices
            }
            .store(in: &cancellable)
        
        bluetoothScanner.scanFailed
            .receive(on: DispatchQueue.main)
            .sink { [weak self] error in
                self?.isScanning = false
                self?.showAnimation = false
                self?.alertMessage =  error as? MyCustomAlert
            }
            .store(in: &cancellable)
    }
    
}
